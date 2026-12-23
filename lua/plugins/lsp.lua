-- LSP = Language Server Protocol. A "language server" is a separate program that
-- understands one language and gives Neovim errors, go-to-definition, renaming, etc.
-- Type  :checkhealth vim.lsp  to see which servers are running.

-- Mason's downloads don't run on NixOS, so servers come from Nix packages there.
local is_nixos = vim.uv.fs_stat("/etc/NIXOS") ~= nil

-- Servers Mason installs for you (everywhere except NixOS)
local mason_servers = { "lua_ls", "basedpyright", "ruff", "powershell_es", "jsonls", "tombi" }

-- Servers you install yourself, and the program each one needs.
-- They are only turned on when that program is found.
local system_servers = {
    clangd = "clangd",
    rust_analyzer = "rust-analyzer",
    nixd = "nixd",
}
if is_nixos then
    system_servers.lua_ls = "lua-language-server"
    system_servers.basedpyright = "basedpyright-langserver"
    system_servers.ruff = "ruff"
    system_servers.jsonls = "vscode-json-language-server"
    system_servers.tombi = "tombi"
end

local function configure_servers()
    vim.lsp.config("lua_ls", {
        settings = {
            Lua = {
                runtime = { version = "LuaJIT" },
                -- teach the server about Neovim's own functions (vim.*)
                workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
                telemetry = { enable = false },
            },
        },
    })

    vim.lsp.config("basedpyright", {
        settings = {
            basedpyright = {
                disableOrganizeImports = true, -- ruff does this
                analysis = { typeCheckingMode = "standard" },
            },
            python = {},
        },
        -- use the project's .venv (created by uv) when there is one
        before_init = function(_, config)
            if not config.root_dir then return end
            local python = vim.fn.has("win32") == 1 and "/.venv/Scripts/python.exe" or "/.venv/bin/python"
            local path = config.root_dir .. python
            if vim.uv.fs_stat(path) then
                config.settings.python.pythonPath = path
            end
        end,
    })

    vim.lsp.config("clangd", {
        -- WebKit is the simplest built-in style with 4-space indentation.
        -- A .clang-format file in a project overrides it.
        cmd = { "clangd", "--background-index", "--fallback-style=WebKit" },
        -- flags for single files that have no build setup
        init_options = { fallbackFlags = { "-Wall", "-Wextra" } },
    })

    -- PowerShell 7 from the Microsoft Store runs fine, but Neovim's "is this installed?"
    -- check doesn't recognise it. Using a function for cmd skips that check.
    if vim.fn.has("win32") == 1 then
        local script = vim.fn.stdpath("data")
            .. "/mason/packages/powershell-editor-services/PowerShellEditorServices/Start-EditorServices.ps1"
        local cache = vim.fn.stdpath("cache")
        local command = ("& '%s' -Stdio -HostName nvim -HostProfileId 0 -HostVersion 1.0.0 -LogLevel Warning"):format(script)
            .. (" -LogPath '%s/powershell_es.log'"):format(cache)
            .. (" -SessionDetailsPath '%s/powershell_es.json'"):format(cache)
        vim.lsp.config("powershell_es", {
            cmd = function(dispatchers)
                return vim.lsp.rpc.start({ "pwsh", "-NoLogo", "-NoProfile", "-Command", command }, dispatchers)
            end,
        })
    end

    vim.lsp.config("nixd", {
        settings = { nixd = { formatting = { command = { "nixfmt" } } } },
    })
end

return {
    {
        "neovim/nvim-lspconfig", -- ready-made settings for each server
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            { "mason-org/mason.nvim", enabled = not is_nixos, cmd = "Mason", opts = {} },
            { "mason-org/mason-lspconfig.nvim", enabled = not is_nixos },
            "saghen/blink.cmp",
        },
        config = function()
            configure_servers()

            if not is_nixos then
                require("mason-lspconfig").setup({
                    ensure_installed = mason_servers,
                    automatic_enable = mason_servers,
                })
            end
            for server, program in pairs(system_servers) do
                if vim.fn.executable(program) == 1 then
                    vim.lsp.enable(server)
                end
            end

            -- How errors look: short text at the end of the line, worst first
            vim.diagnostic.config({
                virtual_text = true,
                severity_sort = true,
                float = { border = "rounded", source = true },
            })

            local group = vim.api.nvim_create_augroup("user_lsp", { clear = true })

            -- Runs each time a server connects to a file. Neovim already provides:
            --   K hover docs    grn rename    gra code action
            --   grr references  gri implementation
            vim.api.nvim_create_autocmd("LspAttach", {
                group = group,
                callback = function(args)
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = args.buf, desc = "Go to definition" })

                    -- ruff also answers K, but basedpyright's docs are the useful ones
                    local client = vim.lsp.get_client_by_id(args.data.client_id)
                    if client and client.name == "ruff" then
                        client.server_capabilities.hoverProvider = false
                    end
                end,
            })

            -- Format on save, with Space t f to switch it off and on
            vim.g.format_on_save = true
            vim.keymap.set("n", "<leader>tf", function()
                vim.g.format_on_save = not vim.g.format_on_save
                vim.notify("Format on save: " .. (vim.g.format_on_save and "on" or "off"))
            end, { desc = "Format on save" })

            vim.api.nvim_create_autocmd("BufWritePre", {
                group = group,
                callback = function(args)
                    if not vim.g.format_on_save then return end
                    -- skip files that no running server can format
                    local can_format = vim.lsp.get_clients({ bufnr = args.buf, method = "textDocument/formatting" })
                    if #can_format > 0 then
                        vim.lsp.buf.format({ bufnr = args.buf, timeout_ms = 2000 })
                    end
                end,
            })
        end,
    },
    {
        -- suggestions while you type
        "saghen/blink.cmp",
        version = "1.*", -- stable releases, which include a prebuilt matcher
        lazy = true, -- loaded together with nvim-lspconfig above
        opts = {
            -- Tab accepts, Ctrl+n / Ctrl+p or the arrows move, Ctrl+e closes
            keymap = { preset = "super-tab" },
            completion = {
                documentation = { auto_show = true, auto_show_delay_ms = 300 },
            },
            signature = { enabled = true }, -- show a function's parameters as you type
            sources = { default = { "lsp", "path", "snippets", "buffer" } },
            cmdline = { enabled = false }, -- keep Neovim's own : completion
        },
    },
}
