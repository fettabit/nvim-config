return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    local langs = { 'lua', 'c', 'python', 'cpp', 'powershell', 'markdown', 'makrdown_inline', 'rust' }

    require('nvim-treesitter').install(langs)

    vim.api.nvim_create_autocmd('FileType', {
      pattern = langs,
      callback = function()
        if pcall(vim.treesitter.start) then
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
