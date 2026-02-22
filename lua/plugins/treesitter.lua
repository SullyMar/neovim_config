--makes code look pretty for the language found
return {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    dependencies = {
        -- auto close tsx tags (for typescript)
        "windwp/nvim-ts-autotag"
    },
    build = ":TSUpdate",
    config = function()

        local ts_config = require("nvim-treesitter.configs")

        ts_config.setup({
            ensure_installed = {"vim", "vimdoc", "lua", "java", "javascript", "typescript", "html", "css", "json", "tsx", "markdown", "markdown_inline", "gitignore"},
            highlight = { enable = true},

            -- tsx auto close tag
            autotag = {
                enable = true
            }
        })
    end
}

