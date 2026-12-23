return {
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000, -- load before other plugins so they pick up the colors
        config = function()
            require("tokyonight").setup({
                style = "night", -- try "storm" or "moon" for a softer look
                transparent = true, -- let the WezTerm background show through
                styles = { floats = "dark", sidebars = "dark" }, -- popups stay solid
            })
            vim.cmd.colorscheme("tokyonight-night")
        end,
    },
    {
        -- status line at the bottom
        "nvim-lualine/lualine.nvim",
        event = "VeryLazy", -- just after startup
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = { theme = "tokyonight" },
        },
    },
}
