return {
    'neovim/nvim-lspconfig',
    dependencies = {
	'williamboman/mason.nvim',
	'williamboman/mason-lspconfig.nvim',
	-- auto completion
	'hrsh7th/nvim-cmp',
	'hrsh7th/cmp-buffer',							
	'hrsh7th/cmp-path',
	'saadparwaiz1/cmp_luasnip',
	'hrsh7th/cmp-nvim-lsp',
	'hrsh7th/cmp-nvim-lua',
	-- snippets
	'L3MON4D3/LuaSnip',
	'rafamadriz/friendly-snippets',
    },
    config = function()
	local autoformat_filetypes = {
	    "lua",
	    "python",
	    "c",
	    "cpp",
	    "rust",
	    "markdown",
	}
	-- create a keymap for vim.lsp.buf.implementation
	vim.api.nvim_create_autocmd('LspAttach', {
	    callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if not client then return end
		if vim.tbl_contains(autoformat_filetypes, vim.bo.filetype) then
		    vim.api.nvim_create_autocmd("BufWritePre", {
			buffer = args.buf,
			callback = function()
			    vim.lsp.buf.format({
				formatting_options = { tabSize = 4, insertSpaces = true },
				bufnr = args.buf,
				id = client.id
			    })
			end
		    })
	    end
	})
    end
}
