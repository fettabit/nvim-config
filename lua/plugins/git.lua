return {
    {
        -- run Git from Neovim, e.g.  :Git commit  or  :Git push
        "tpope/vim-fugitive",
        cmd = { "Git", "G", "Gdiffsplit", "Gvdiffsplit", "Gread", "Gwrite" },
        keys = {
            { "<leader>gs", "<cmd>Git<CR>", desc = "Git status" },
        },
    },
    {
        -- marks changed lines at the left edge
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            on_attach = function(bufnr)
                local gs = require("gitsigns")
                local function map(keys, action, desc)
                    vim.keymap.set("n", keys, action, { buffer = bufnr, desc = desc })
                end
                map("]h", function() gs.nav_hunk("next") end, "Next Git change")
                map("[h", function() gs.nav_hunk("prev") end, "Previous Git change")
                map("<leader>hp", gs.preview_hunk, "Preview change")
                map("<leader>hs", gs.stage_hunk, "Stage / unstage change")
                map("<leader>hr", gs.reset_hunk, "Undo change")
                map("<leader>hb", function() gs.blame_line({ full = true }) end, "Who changed this line")
            end,
        },
    },
}
