-- Buffer-local settings for markdown buffers. vim-markdown's options
-- (g:vim_markdown_*) are set in lua/custom/plugins/vim-markdown.lua, before
-- the plugin reads them.
local opt = vim.opt_local
opt.formatoptions = 'tcqjnpw'
opt.conceallevel = 1
