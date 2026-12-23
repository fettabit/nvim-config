-- Autocommands: things Neovim does by itself when something happens.
local group = vim.api.nvim_create_augroup("user_config", { clear = true })

-- Briefly highlight text when you copy it
vim.api.nvim_create_autocmd("TextYankPost", {
    group = group,
    callback = function()
        vim.hl.hl_op()
    end,
})

-- 2-space indentation where that is the convention
vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = { "nix", "json", "jsonc", "toml", "yaml" },
    callback = function()
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.softtabstop = 2
    end,
})

-- Wrap long lines at word boundaries in prose only
vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = { "markdown", "text", "gitcommit" },
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        vim.opt_local.breakindent = true
    end,
})
