-- Accurate syntax highlighting and indentation
return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        pin = true, -- the project was archived, so stay on this working version
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").install({
                "c",
                "cpp",
                "json",
                "lua",
                "markdown",
                "markdown_inline",
                "nix",
                "powershell",
                "python",
                "rust",
                "toml",
            })

            -- These are Neovim filetypes, which can differ from the parser names above
            -- (PowerShell files are "ps1"). Check a file's type with  :set filetype?
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
                pattern = {
                    "c",
                    "cpp",
                    "json",
                    "jsonc",
                    "lua",
                    "markdown",
                    "nix",
                    "ps1",
                    "python",
                    "rust",
                    "toml",
                },
                callback = function(args)
                    if pcall(vim.treesitter.start, args.buf) then
                        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end,
    },
    {
        -- keeps the current function's name visible at the top while you scroll
        "nvim-treesitter/nvim-treesitter-context",
        event = { "BufReadPost", "BufNewFile" },
        opts = { max_lines = 3 },
    },
}
