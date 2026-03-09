--leader key, basically acts as the first key for some of the motions (first one on line 24)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

--remove search highlights after searching 
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Remove Search Highlights" }) -- Pressing * will highlight the work you are hovering over, to stop highlighting press Esc

--Exit vims terminal mode
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" }) 

-- Optional (REMOVE arrow key in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use H to move left"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use L to move right"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use K to move up"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use J to move down"<CR>')

-- better window navigation
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc =  "Move focus to left window"})
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", {desc =  "Move focus to right window"})
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", {desc =  "Move focus to the lower window"})
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", {desc =  "Move focus to the upper window"})

--split window vertically
vim.keymap.set("n", "<leader>wv", ":vsplit<cr>", {desc =  "[W]indow Split [V]ertically"})
vim.keymap.set("n", "<leader>wh", ":split<cr>", {desc =  "[W]indow Split [H]orizontally"}) -- to close the split window, click it and :q

    -- stay in indent mode
vim.keymap.set("v", "<", "<gv", {desc =  "ident left in visual mode"}) -- press < twice to force it, once and move up or down a line (But that is kinda aids)
vim.keymap.set("v", ">", ">gv", {desc = "indent right in visual mode"}) -- same as above with >

-- Run jrun script from within Neovim
vim.keymap.set('n', '<leader>jj', ':!jrun<CR>', { desc = '[J]ava [J]run script' })
vim.keymap.set("n", "<leader>jn", function() require("java-project").new_project() end, { desc = "Create New Java Proj"})
vim.keymap.set("n", "<F5>", ":w<CR>:!jr %:t:r<CR>", { desc = "Run Given Java File"})
-- Used to kill a springboot project that is on the given port
vim.keymap.set('n', '<leader>k', function()
  local port = vim.fn.input('Port to kill: ')
  vim.cmd('!' .. 'kill_port.sh ' .. port)
end, { desc = 'Kill process on port' })

--shift up/down to move faster
vim.keymap.set("n", "<S-down>", "10j", { noremap = true, silent = true})
vim.keymap.set("n", "<S-up>", "10k", { noremap = true, silent = true})

--Popup for error messages
vim.keymap.set("n", "<leader>er", vim.diagnostic.open_float, { desc = "Show diagnostic" })
vim.keymap.set("n", "K", vim.diagnostic.open_float)
