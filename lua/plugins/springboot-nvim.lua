-- small springboot configs
return { 
    "elmcgill/springboot-nvim",
    dependencies = {
        "neovim/nvim-lspconfig",
        "mfussenegger/nvim-jdtls"
    },
    config = function() 
        local springboot_nvim = require("springboot-nvim")

        -- start spring application in terminal
        vim.keymap.set("n", "<leader>jr",springboot_nvim.boot_run, { desc = "Run Springboot Application"})
        -- creates java class
        vim.keymap.set("n", "<leader>jc", springboot_nvim.generate_class, { desc = "Create Java Class" })
        -- creates java interface
        vim.keymap.set("n", "<leader>ji", springboot_nvim.generate_interface, {desc = "Create Java Interface"})
        --create enum
        vim.keymap.set("n", "<leader>je", springboot_nvim.generate_enum, { desc = "Create Java Enum"})

        springboot_nvim.setup({
            jdtls = false,
        }) -- default configs
    end
}

