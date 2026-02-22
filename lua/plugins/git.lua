return {
	{
		"lewis6991/gitsigns.nvim",
		config = function()
			require("gitsigns").setup({})
			vim.keymap.set("n", "<leader>gh", ":Gitsigns preview_hunk<CR>", { desc = "Git preview hunk" })
		end,
	},
    {
        "tpope/vim-fugitive",
        config = function()
            vim.keymap.set("n", "<leader>gb", ":Git blame<cr>", { desc = "Git blamen"})
            vim.keymap.set("n", "<leader>gA", ":Git add .<cr>", { desc = "git add all"})
            vim.keymap.set("n", "<leader>gc", ":Git commit", { desc = "Git commit"})
            vim.keymap.set("n", "<leader>gp", ":Git push", { desc = "Git push"})
        end
    }
}
