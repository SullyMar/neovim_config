--This file configures the JDTLS

--helper functions
local function getJdtls()
	-- Use stdpath instead of Mason API
	local jdtlsPath = vim.fn.stdpath("data") .. "/mason/packages/jdtls"
	local launcher = vim.fn.glob(jdtlsPath .. "/plugins/org.eclipse.equinox.launcher_*.jar")
	local SYSTEM = "linux"
	local config = jdtlsPath .. "/config_" .. SYSTEM
	local lombok = jdtlsPath .. "/lombok.jar"
    -- this is where your java runtime is
    -- download an older version and  add its path here instead if you need them.
    local java_cmd = "/usr/lib/jvm/java-21-openjdk-amd64/bin/java" 
	return launcher, config, lombok, java_cmd
end

-- Adds debugging and testing support for Java
-- java-debug-adapter is the debugging tool
-- java-test is the testing tool
local function getBundles()
	local javaDebugPath = vim.fn.stdpath("data") .. "/mason/packages/java-debug-adapter"
	local bundles = {
		vim.fn.glob(javaDebugPath .. "/extension/server/com.microsoft.java.debug.plugin-*.jar", 1),
	}
	local javaTestPath = vim.fn.stdpath("data") .. "/mason/packages/java-test"
	local testJars = vim.split(vim.fn.glob(javaTestPath .. "/extension/server/*.jar", 1), "\n")
	vim.list_extend(bundles, testJars)
	return bundles
end

--where internal jdtls information about your projects get stored,
local function getWorkspace()
	local home = os.getenv("HOME")
	local workspacePath = home .. "/projects/workspace/" -- where projects get stored
	local projectName = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
	local workspaceDir = workspacePath .. projectName

	return workspaceDir
end

-- Find jars in the current proj
local function getProjectJars()
	local jars = {}
	local rootDir = vim.fn.getcwd()
	local foundJars = vim.fn.glob(rootDir .. "/lib/*.jar", 1, 1)
	for _, jar in ipairs(foundJars) do
		table.insert(jars, jar)
	end
	return jars
end

--do java things as a vim command
local function javaKeymaps()
    --run jdtCompile
	vim.cmd(
		"command! -buffer -nargs=? -complete=custom,v:lua.require'jdtls'._complete_compile JdtCompile lua require('jdtls'.compile(<f-args>)"
	)
	--refresh maven/gradle
	vim.cmd("command! -buffer JdtUpdateConfig lua require('jdtls').update_project_config()")
	--run jdtBytecode
	vim.cmd("command! -buffer JdtByteCode lua require('jdtls').javap()")
	--run Jshell
	vim.cmd("command! -buffer JdtShell lua require('jdtls').jshell()")
	--organize imports inside project
	vim.keymap.set(
		"n",
		"<leader>jo",
		"<Cmd> lua require('jdtls').organize_imports()<CR>",
		{ desc = "[J]ava [O]rganize Imports" }
	)
	--extract code under cursor to a variable
	vim.keymap.set(
		"n",
		"<leader>jv",
		"<Cmd> lua require('jdtls').extract_variable()<CR>",
		{ desc = "[J]ava Extract [V]ariable"}
	)
	--same thing as above just in visual mode.
	vim.keymap.set(
		"v",
		"<leader>jv",
		"<Esc><Cmd> lua require('jdtls').extract_variable(true)<CR>",
		{ desc = "[J]ava extract [V]ariable"}
	)
	-- Set a Vim motion to <Space> + <Shift>J + <Shift>C to extract the code under the cursor to a static variable
	vim.keymap.set(
		"n",
		"<leader>jc",
		"<Cmd> lua require('jdtls').extract_constant()<CR>",
		{ desc = "[J]ava Extract [C]onstant"}
	)
	-- Set a Vim motion to <Space> + <Shift>J + <Shift>C to extract the code selected in visual mode to a static variable
	vim.keymap.set(
		"v",
		"<leader>jc",
		"<Esc><Cmd> lua require('jdtls').extract_constant(true)<CR>",
		{ desc = "[J]ava Extract [C]onstant"}
	)
	-- Set a Vim motion to <Space> + <Shift>J + t to run the test method currently under the cursor
	vim.keymap.set(
		"n",
		"<leader>jt",
		"<Cmd> lua require('jdtls').test_nearest_method()<CR>",
		{ desc = "[J]ava [T]est Method"}
	)
	-- Set a Vim motion to <Space> + <Shift>J + t to run the test method that is currently selected in visual mode
	vim.keymap.set(
		"v",
		"<leader>jt",
		"<Esc><Cmd> lua require('jdtls').test_nearest_method(true)<CR>",
		{ desc = "[J]ava [T]est Method"}
	)
	-- Set a Vim motion to <Space> + <Shift>J + <Shift>T to run an entire test suite (class)
	vim.keymap.set(
		"n",
		"<leader>ja",
		"<Cmd> lua require('jdtls').test_class()<CR>",
		{ desc = "[J]ava [T]est Class"}
	)
	-- Set a Vim motion to <Space> + <Shift>J + u to update the project configuration
	vim.keymap.set("n", "<leader>ju", "<Cmd> JdtUpdateConfig<CR>", { desc = "[J]ava [U]pdate Config"})
end

--runs the jdtls server
local function setupJdtls()
	local jdtls = require("jdtls")
	local launcher, osConfig, lombok, java_cmd = getJdtls()
	local workspaceDir = getWorkspace()
	local bundles = getBundles()
	local projectJars = getProjectJars()
	local rootDir = jdtls.setup.find_root({ ".git", ".classpath", "mvnw", "gradlew", "pom.xml", "build.gradle" }) -- looks for root dir of project

	if not rootDir then
		rootDir = vim.fn.getcwd()
	end

	-- what the JDTLS is capable of doing
	local capabilities = {
		workspace = {
			configuration = true,
		},
		textDocument = {
			completion = {
				snippetSupport = false, -- dont auto complete snippets
			},
		},
	}
	local lsp_capabilities = require("cmp_nvim_lsp").default_capabilities()

	for k, v in pairs(lsp_capabilities) do
		capabilities[k] = v
	end
	-- Get the default extended client capablities of the JDTLS language server
	local extendedClientCapabilities = jdtls.extendedClientCapabilities
	-- Modify one property called resolveAdditionalTextEditsSupport and set it to true
	extendedClientCapabilities.resolveAdditionalTextEditsSupport = true

	--build classpath with jars
	local classpath = table.concat(projectJars, ":")

	--set the command that starts the jdtls language server jar
	local cmd = {
	    java_cmd,	
		"-Declipse.application=org.eclipse.jdt.ls.core.id1",
		"-Dosgi.bundles.defaultStartLevel=4",
		"-Declipse.product=org.eclipse.jdt.ls.core.product",
		"-Dlog.protocol=true",
		"-Dlog.level=ALL",
		"-Xmx1g",
		"--add-modules=ALL-SYSTEM",
		"--add-opens",
		"java.base/java.util=ALL-UNNAMED",
		"--add-opens",
		"java.base/java.lang=ALL-UNNAMED",
		"-javaagent:" .. lombok,
		"-jar",
		launcher,
		"-configuration",
		osConfig,
		"-data",
		workspaceDir,
	}

	--set up setting for the Java lsp
	local settings = {
		java = {
			format = {
				enabled = true,
				--google style guide for formatting
				settings = {
					url = vim.fn.stdpath("config") .. "/lang_servers/intellij-java-google-style.xml",
					profile = "GoogleStyle",
				},
			},
			-- download archives from eclipse automatically
			eclipse = {
				downloadSources = true,
			},
			--download archives from maven automatically
			maven = {
				downloadSources = true,
			},
			-- Http signature help
			signatureHelp = {
				enabled = true,
			},
			contextProvider = {
				preferred = "fernflower", --bytecode decompiler (recommended one to use)
			},
			--organize imports automatically
			saveActions = {
				organizeImports = true,
			},
			--completion options
			completion = {
				-- ranks the places to import static members from (this is all for testing)
				favoriteStaticMembers = {
					"org.hamcrest.MatcherAssert.assertThat",
					"org.hamcrest.Matchers.*",
					"org.hamcrest.CoreMatchers.*",
					"org.junit.jupiter.api.Assertions",
					"java.util.Objects.requireNonNull",
					"java.util.Objects.requireNonNullElse",
					"org.mockito.Mockito.*",
				},
				-- dont suggest imports from these providers
				filteredTypes = {
					"com.sun.*",
					"io.micrometer.shaded.*",
					"jdk.*",
					"sun.*",
				},
				-- set order fo which provider LSP should organize imports
				importOrder = {
					"java",
					"jakarta",
					"javax",
					"com",
					"org",
				},
			},
			sources = {
				-- how many imports from a specific package should be imported before automatically combining into one (Java.swing.*)
				organizeImports = {
					starThreshold = 9999, -- high as number to stop it from doing it :)
					staticThreshold = 9999,
				},
			},
			codeGeneration = {
				-- make toString return in json format
				toString = {
					template = "{${object.className}${member.name} = ${member.value}, ${otherMembers}}",

				},
				-- use the java 7 object methods for generating hashcode/equals
				hashCodeEquals = {
					useJava7Object = true,
				},
				-- use code blocks when generating code
				useBlocks = true,
			},
			-- if changes to roject require dev to update project configuration, advise developer before accepting the changes
			configuration = {
				updateBuildConfiguration = "interactive",
			},
			-- self explanatory
			referenceCodeLens = {
				enabled = true,
			},
			-- inlay hintsfor paramater names
			inlayHints = {
				parameterNames = {
					enabled = "all",
				},
			},
			-- configuration for non Maven/Gradle projects
			project = {
				referencedLibraries = projectJars,
				sourcePaths = {
					"src",
					"test",
				},
			},
		},
	}

	local init_options = {
		bundles = bundles,
		extendedClientCapabilities = extendedClientCapabilities,
	}

	-- when the server is attached, do all of this
	local on_attach = function(_, bufnr)

		-- Map the Java specific key mappings once the server is attached
		javaKeymaps()

		-- Setup the java debug adapter of the JDTLS server
		require("jdtls.dap").setup_dap()
		-- Find the main method(s) of the application so the debug adapter can successfully start up the application
		-- Sometimes this will randomly fail if language server takes to long to startup for the project, if a ClassDefNotFoundException occurs when running
		-- the debug tool, attempt to run the debug tool while in the main class of the application, or restart the neovim instance
		-- Unfortunately I have not found an elegant way to ensure this works 100%
		require("jdtls.dap").setup_dap_main_class_configs()
		-- Enable jdtls commands to be used in Neovim
		require("jdtls.setup").add_commands()
		-- Refresh the codelens
		-- Code lens enables features such as code reference counts, implemenation counts, and more.
		vim.lsp.codelens.refresh()

		-- Setup a function that automatically runs every time a java file is saved to refresh the code lens
		vim.api.nvim_create_autocmd("BufWritePost", {
			pattern = { "*.java" },
			callback = function()
				local _, _ = pcall(vim.lsp.codelens.refresh)
			end,
		})
	end
	local config = {
		cmd = cmd,
		rootDir = rootDir,
		settings = settings,
		capabilities = capabilities,
		init_options = init_options,
		on_attach = on_attach,
	}

	--start the jdtls server
	require("jdtls").start_or_attach(config)
end

return {
	setupJdtls = setupJdtls,
}
