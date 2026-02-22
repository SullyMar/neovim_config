return { 
    "bluz71/vim-moonfly-colors",
    name = "moonfly",
    lazy = false,
    priority = 1000,
    config = function()
        -- apply globally at startup
        vim.cmd("colorscheme moonfly")

        -- re-apply for Java buffers
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "java",
            callback = function()
                vim.cmd("colorscheme moonfly")
            end,
        })
    end
} 
