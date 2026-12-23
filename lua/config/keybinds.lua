-- Space is the "leader" key. This must be set before any plugin loads.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

map("i", "jk", "<Esc>", { desc = "Leave insert mode" })
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show full error" })

-- Plugin keys live in each plugin's own file under lua/plugins/.
