-- left column and similar setting
vim.opt.number = true -- display line number on left side
vim.opt.numberwidth = 2 -- set width of line number column (normal is 4)
vim.opt.signcolumn = "yes" -- always show sign column
vim.opt.wrap = false -- line wrap (display everything within that line on one line)
vim.opt.scrolloff = 10 -- number of lines to keep above and below the cursor (helps with centering)
vim.opt.sidescrolloff = 8 -- number of columns to keep left/right  of cursor

-- tab/spacing
vim.opt.expandtab = true -- converts tabs to spaces
vim.opt.shiftwidth = 4 -- number of spaces that is automatically inserted for each indentation level
vim.opt.tabstop = 4 -- space for tabs
vim.opt.softtabstop = 4 -- number of spaces insterted for <Tab> key
vim.opt.smartindent = true -- automatically indent for you
vim.opt.breakindent = true -- line break indent

--general behaviours
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1 -- remove file explorer netRW
vim.opt.backup = false -- disable backup file creation
vim.opt.clipboard = "unnamedplus" -- system clipboard access, sometimes doestn work (WSL issue)
vim.opt.conceallevel = 0 -- show concealed characters in markdown files
vim.opt.fileencoding = "utf-8" -- set file encoding
vim.opt.mouse = "a" -- enable mouse support within neovim (allows you to use mouse to drag things within neovim)
vim.opt.showmode = true -- hide mode display (the insert mode at the bottom)
vim.opt.splitbelow = true -- force horizontal  split to be below current window
vim.opt.splitright = true -- force vertical split to show to the right
vim.opt.termguicolors = true -- enable term gui colors
vim.opt.timeoutlen = 1000 -- set timeout for mapped sequences
vim.opt.undofile = true -- undo with CTRL u
vim.opt.updatetime = 100 -- set for faster completion (key map)
vim.opt.writebackup = false -- prevent editing files being edited elsewhere
vim.opt.cursorline = true -- highlight the current line you are on

--searching behaviours
vim.opt.hlsearch = true -- highlight all word matches in search
vim.opt.ignorecase = true -- ignore case sensitivity in search
vim.opt.smartcase = true -- match case if explicitily stated


