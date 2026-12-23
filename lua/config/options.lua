-- Editor behaviour. To read about any option, type  :help 'name'  (with the quotes).
local opt = vim.opt

-- Line numbers: the real number on the current line, distances on the others
opt.number = true
opt.relativenumber = true
opt.cursorline = true

-- Indentation: pressing Tab inserts 4 spaces
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4

-- Searching: ignore upper/lower case unless you type a capital letter
opt.ignorecase = true
opt.smartcase = true

-- Display
opt.termguicolors = true
opt.signcolumn = "yes" -- always leave room for Git/error icons so text doesn't jump
opt.scrolloff = 8      -- keep 8 lines visible above and below the cursor
opt.sidescrolloff = 8
opt.wrap = false       -- turned on for Markdown/text in autocmds.lua
opt.showmode = false   -- lualine already shows the mode
opt.laststatus = 3     -- one status line for all splits
opt.splitright = true
opt.splitbelow = true

-- Files
opt.undofile = true -- undo still works after closing and reopening a file

-- Speed: how long Neovim waits before showing hints / finishing a key sequence
opt.updatetime = 250
opt.timeoutlen = 400

-- Share the system clipboard. Scheduled so it doesn't slow down startup.
vim.schedule(function()
    opt.clipboard = "unnamedplus"
end)
