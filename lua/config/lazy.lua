-- Bootstrap lazy.nvim and load every spec in lua/plugins/.
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({ { import = 'plugins' } }, {
  -- Plugins marked `dev = true` load from ~/code/<name> when that checkout exists
  -- (edit + restart, no push needed); elsewhere they are cloned from GitHub.
  dev = { path = '~/code', fallback = true },
  ui = {
    -- With a Nerd Font, lazy's default icons; otherwise plain unicode ones
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘', config = '🛠', event = '📅', ft = '📂', init = '⚙', keys = '🗝',
      plugin = '🔌', runtime = '💻', require = '🌙', source = '📄', start = '🚀',
      task = '📌', lazy = '💤 ',
    },
  },
})
