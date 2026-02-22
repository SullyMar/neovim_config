return {
    {
        "nvim-telescope/telescope.nvim",
        --version
        tag = "0.1.6",
        dependencies =  {
           --general purpose plugin to build user interfaces in neovim plugins
           "nvim-lua/plenary.nvim"
        },
        config = function()
            --access local functions of telescope
            local builtin = require("telescope.builtin")

            --find files by names
            vim.keymap.set('n', '<leader>ff', builtin.find_files, {desc = "[F]ind [F]iles"})
            --search for files based on text inside of them (maybe looking for function or varibale
            vim.keymap.set("n", "<leader>fg", builtin.live_grep, {desc = "[F]ind by [G]rep"})
            --search for code diagnostics in current code
            vim.keymap.set("n", "<leader>fd", builtin.diagnostics, {desc = "[F]ind [D]iagnostics"})
            --resume previous search
            vim.keymap.set("n", "<leader>fr", builtin.resume, {desc = "[F]inder [R]esume"})
            --search recent files
            vim.keymap.set("n", "<leader>f.", builtin.oldfiles, {desc = "[F]ind Recent files ('.' for repeat)"})
            --search for open buffers
            vim.keymap.set("n", "<leader>fb", builtin.buffers, {desc = "[F]ind Existing [B]uffers" })
        end
     },
    {
        "nvim-telescope/telescope-ui-select.nvim",
        config = function()
            --access to navigation functions
            local actions = require("telescope.actions")

            require("telescope").setup({
                extensions =  {
                    ["ui-select"] = {
                        require("telescope.themes").get_dropdown {}
                    }
                },
                --mapping to navigate through items in telescope io
                mappings = {
                    i = {
                        -- insert mode only keymaps below

                        -- <ctrl> + n to go to next option
                        ["<C-n>"] = actions.cycle_history_next,

                        -- <ctrl> + p to go to previous action
                        ["<C-p>"] = actions.cycle_history_prev,

                        --<ctrl> + j to go to the next preview
                        ["<C-j>"] = actions.move_selection_next,

                        --<ctrl> + k to go to the previous preview
                        ["<C-k>"] = actions.move_selection_previous,
                    }
                },

                -- load the telescope ui
                require("telescope").load_extension("ui-select")

            })
        end
    }
}

