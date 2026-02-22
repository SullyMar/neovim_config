-- linting/formatting for code
return { 
    "nvimtools/none-ls.nvim",
    dependencies = {
        "nvimtools/none-ls-extras.nvim",
    },
    config = function() 
        local null_ls = require("null-ls")
        null_ls.setup({
            sources = {
                --lua formatting
                null_ls.builtins.formatting.stylua,
                --eslint for js
                require("none-ls.diagnostics.eslint_d"),
                --makes things pretty for non lua/java
                null_ls.builtins.formatting.prettier,
            }
        })

        vim.keymap.set("n", "<leader>cf", vim.lsp.buf.format, { desc = "Code Format"})
    end
}
