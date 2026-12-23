return {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "Telescope",
    -- listing keys here means Telescope only loads when you first press one
    keys = {
        { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
        { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Search text in files" },
        { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Find open files" },
        { "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Search help" },
    },
}
