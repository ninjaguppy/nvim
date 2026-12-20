-- Editing helpers. (Commenting: Neovim's built-in gc / gcc.)
return {
  'tpope/vim-sleuth', -- detect tabstop and shiftwidth automatically

  { -- mini.ai: better around/inside text objects; mini.surround: sa / sd / sr
    'echasnovski/mini.nvim',
    config = function()
      require('mini.ai').setup { n_lines = 500 }
      require('mini.surround').setup()
    end,
  },

  { -- autopairs
    'echasnovski/mini.pairs',
    event = 'InsertEnter',
    opts = {
      mappings = {
        ['`'] = false,
      },
    },
  },

  { -- edit directories like a buffer (<leader>fo)
    'stevearc/oil.nvim',
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {},
    dependencies = { { 'echasnovski/mini.icons', opts = {} } },
  },

  {
    'cuducos/yaml.nvim',
    ft = { 'yaml' },
    dependencies = {
      'nvim-treesitter/nvim-treesitter',
      'folke/snacks.nvim',
    },
  },
}
