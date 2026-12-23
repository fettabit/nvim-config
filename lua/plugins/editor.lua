-- Small editing helpers
return {
    {
        -- press Space (or g, z, [ ...) and pause to see what you can type next
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            spec = {
                { "<leader>f", group = "Find" },
                { "<leader>g", group = "Git" },
                { "<leader>h", group = "Git change (hunk)" },
                { "<leader>t", group = "Toggle" },
                { "gr", group = "Code actions (LSP)" },
                { "s", group = "Surround" },
            },
        },
    },
    {
        -- file browser: edit the list like text, then :w to apply the changes
        "stevearc/oil.nvim",
        lazy = false, -- so that opening a folder (nvim .) works
        dependencies = { "nvim-tree/nvim-web-devicons" },
        keys = {
            { "-", "<cmd>Oil<CR>", desc = "Open file browser" },
            { "<leader>cd", "<cmd>Oil<CR>", desc = "Open file browser" },
        },
        opts = {
            view_options = { show_hidden = true },
        },
    },
    {
        -- types the closing bracket or quote for you
        "nvim-mini/mini.pairs",
        event = "InsertEnter",
        opts = {},
    },
    {
        -- saiw" puts quotes around a word, sd" removes them, sr"' swaps them
        "nvim-mini/mini.surround",
        keys = {
            { "sa", mode = { "n", "x" }, desc = "Add surrounding" },
            { "sd", desc = "Delete surrounding" },
            { "sr", desc = "Replace surrounding" },
        },
        opts = {},
    },
    {
        -- thin vertical lines showing nesting
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        event = { "BufReadPost", "BufNewFile" },
        opts = {
            indent = { char = "│" },
            scope = { enabled = false },
        },
    },
    {
        -- shows color codes such as #7aa2f7 in their own color
        "brenoprata10/nvim-highlight-colors",
        event = { "BufReadPost", "BufNewFile" },
        opts = {},
    },
}
