return { 
    --shorten github url
    "nvim-tree/nvim-tree.lua",
    config = function() 
        vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", {desc = "Toogle [E]xplorer"})
        require("nvim-tree").setup({
            hijack_netrw = true,
            auto_reload_on_write = true,
            filters = {
                git_ignored = false,
            },
        })
    end
}
