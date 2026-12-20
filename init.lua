-- Neovim config for math writing: LaTeX (vimtex), Markdown, notes, LuaSnip.
-- Layout (see CLAUDE.md):
--   lua/config/    options, keymaps, autocmds, lazy bootstrap, Colemak remaps
--   lua/plugins/   lazy specs, grouped by concern
--   luasnippets/   snippets (markdown extends tex)
--   lua/kernels/   note export (daily notes: research.nvim);  lua/git-on-exit.lua

-- Leader must be set before lazy loads any plugin
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true

require 'config.options'
require 'config.keymaps'
require 'config.autocmds'
require 'config.lazy'
require 'config.autocorrect'
require 'config.colemak' -- after the plugins, so its remaps win

require('kernels').setup()
require('git-on-exit').setup()
