vim.api.nvim_create_autocmd("FileType", {
    pattern = "java",
    callback = function()
        require('config.jdtls').setupJdtls()
    end,
    group = vim.api.nvim_create_augroup("jdtls_lsp", { clear = true }),
})
