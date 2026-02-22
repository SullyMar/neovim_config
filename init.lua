-- where lazy will clone plugin code
--
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- check to see if lazy itself has been cloned, if not clone it into the lazy.nvim directory
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
-- add lazy to path
vim.opt.rtp:prepend(lazypath)

-- declare options for lazy
local opts = {
	change_detection = { -- dont notify me about changes
		notify = false,
	},
	checker = {
		enabled = true, -- check for package updates for me
		notify = false, -- dont spam, you will check for updates
	},
}

-- load the config from the config/options.lua file
require("config.options")
--load keymaps from config/keymaps.lua file (keymaps = keyboard shortcuts)
require("config.keymaps")
require("config.autocmds")
--setup lazy, this always has to be last
require("lazy").setup("plugins", opts)
