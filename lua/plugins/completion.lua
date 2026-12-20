-- Completion (nvim-cmp) and snippets (LuaSnip; snippet files in luasnippets/).
return {
  {
    'hrsh7th/nvim-cmp',
    dependencies = {
      {
        'L3MON4D3/LuaSnip',
        -- jsregexp, for regex triggers in snippets
        build = (function()
          if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
            return
          end
          return 'make install_jsregexp'
        end)(),
        -- The one place LuaSnip is set up and its snippets loaded.
        -- (<leader>L in lua/config/keymaps.lua reloads the snippets.)
        opts = {
          enable_autosnippets = true,
          store_selection_keys = '<Tab>',
        },
        config = function(_, opts)
          local ls = require 'luasnip'
          ls.setup(opts)
          ls.filetype_extend('markdown', { 'tex' }) -- markdown/ holds only the $$ overrides
          require('luasnip.loaders.from_lua').load { paths = vim.fn.stdpath 'config' .. '/luasnippets/' }

          -- <Tab>: expand a snippet or jump to its next field (insert), jump (select)
          vim.keymap.set('i', '<Tab>', function()
            return ls.expand_or_jumpable() and '<Plug>luasnip-expand-or-jump' or '<Tab>'
          end, { expr = true, silent = true, remap = true })
          vim.keymap.set('s', '<Tab>', function()
            return ls.jumpable(1) and '<Plug>luasnip-jump-next' or '<Tab>'
          end, { expr = true, silent = true, remap = true })
        end,
      },
      'saadparwaiz1/cmp_luasnip',
      'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-path',
      'micangl/cmp-vimtex', -- only offers items in tex buffers
      'jc-doyle/cmp-pandoc-references',
    },
    config = function()
      local cmp = require 'cmp'
      local luasnip = require 'luasnip'

      cmp.setup {
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        completion = { completeopt = 'menu,menuone,noinsert' },
        mapping = cmp.mapping.preset.insert {
          ['<C-n>'] = cmp.mapping.select_next_item(),
          ['<C-p>'] = cmp.mapping.select_prev_item(),
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-y>'] = cmp.mapping.confirm { select = true },
          ['<C-Space>'] = cmp.mapping.complete {},
          -- <C-l> / <C-h>: next / previous snippet field
          ['<C-l>'] = cmp.mapping(function()
            if luasnip.expand_or_locally_jumpable() then
              luasnip.expand_or_jump()
            end
          end, { 'i', 's' }),
          ['<C-h>'] = cmp.mapping(function()
            if luasnip.locally_jumpable(-1) then
              luasnip.jump(-1)
            end
          end, { 'i', 's' }),
        },
        sources = {
          { name = 'nvim_lsp' },
          { name = 'luasnip' },
          { name = 'path' },
          { name = 'pandoc_references' },
          { name = 'vimtex' },
          { name = 'buffer' },
        },
      }
    end,
  },
}
