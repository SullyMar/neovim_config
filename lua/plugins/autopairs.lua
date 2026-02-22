-- autoclose curly braces, parenthesis, etc..
return {
    "windwp/nvim-autopairs",
    event = { "InsertEnter" },
    dependencies = {
        "hrsh7th/nvim-cmp"
    },
    config = function()
        require("nvim-autopairs").setup({
            check_ts = true,
            ts_config = {
                lua =  {"string"},
                javascript = {"template_string"},
                java = false,
            }
        })

    local cmp_autopairs = require("nvim-autopairs.completion.cmp")
    local cmp = require("cmp")
    -- if comepletions requires a closing bracket auto close it for us
    cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end
}

