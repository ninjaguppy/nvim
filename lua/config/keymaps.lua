-- Keymaps that don't belong to a plugin. Plugin keys live in their spec
-- (lua/plugins/*.lua); Colemak remaps in lua/config/colemak.lua.
local map = vim.keymap.set

map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostics
map('n', '[d', function() vim.diagnostic.jump { count = -1, float = true } end, { desc = 'Go to previous [D]iagnostic message' })
map('n', ']d', function() vim.diagnostic.jump { count = 1, float = true } end, { desc = 'Go to next [D]iagnostic message' })
map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Terminal: leave terminal mode (may not work in every terminal emulator)
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Windows
map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
map('n', '<leader>wv', '<C-w>v', { desc = 'Split [V]ertically' })
map('n', '<leader>ws', '<C-w>s', { desc = '[S]plit Horizontally' })
map('n', '<leader>wm', '<C-w>h', { desc = 'Focus Left' })
map('n', '<leader>wn', '<C-w>j', { desc = 'Focus Down' })
map('n', '<leader>we', '<C-w>k', { desc = 'Focus Up' })
map('n', '<leader>wi', '<C-w>l', { desc = 'Focus Right' })
map('n', '<leader>wq', '<C-w>c', { desc = '[Q]uit Window' })
map('n', '<leader>wk', '<cmd>bdelete<cr>', { desc = '[K]ill buffer and window' })

-- Files and buffers
map('n', '<leader>fs', '<cmd>w<cr>', { desc = '[F]ile [S]ave' })
map('n', '<leader>fo', '<cmd>Oil<cr>', { desc = '[O]il' })
map('n', '<leader>bb', function() Snacks.picker.buffers() end, { desc = 'View [B]uffers' })
map('n', '<leader>`', '<cmd>b#<cr>', { desc = 'Switch to previous buffer' })
map('n', '<leader>bk', '<cmd>bp<bar>sp<bar>bn<bar>bd<cr>', { desc = '[K]ill buffer and window' })

-- Writing
map('n', '<leader>S', '<cmd>set spell!<CR>', { desc = 'Toggle spell check', silent = true })
map('n', '<leader>nn', '<cmd>KernelsDailyNote<cr>', { desc = 'Open Daily [N]ote' })
map('n', '<leader>L', function()
  require('luasnip.loaders.from_lua').load { paths = vim.fn.stdpath 'config' .. '/luasnippets/' }
end, { desc = 'Reload [L]uasnip' })
