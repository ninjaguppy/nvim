return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'master', -- this config uses the master API (nvim-treesitter.configs); 'main' is a rewrite
    build = ':TSUpdate',
    opts = {
      ensure_installed = { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'vim', 'vimdoc' },
      auto_install = true,
      -- latex: highlighting comes from vimtex, and building this parser needs the tree-sitter CLI
      ignore_install = { 'markdown', 'latex' },
      highlight = {
        enable = true,
        disable = { 'markdown', 'latex' },
        additional_vim_regex_highlighting = { 'ruby' },
      },
      indent = { enable = true, disable = { 'ruby' } },
    },
    config = function(_, opts)
      require('nvim-treesitter.install').prefer_git = true
      ---@diagnostic disable-next-line: missing-fields
      require('nvim-treesitter.configs').setup(opts)
    end,
  },
}
