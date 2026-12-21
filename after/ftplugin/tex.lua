-- Buffer-local settings for tex buffers. vimtex's own options (g:vimtex_*)
-- are set in lua/plugins/tex.lua (vimtex's init): vimtex reads them before this
-- file runs, so setting them here came too late for the first tex buffer.
local opt = vim.opt_local
opt.conceallevel = 1
opt.formatoptions = 'tcqjpw'
opt.wrap = true
opt.expandtab = true -- expand tab input with spaces characters
opt.smartindent = true -- syntax aware indentations for newline inserts
opt.tabstop = 2 -- num of space characters per tab
opt.shiftwidth = 2 -- spaces per indentation level

vim.cmd.hi 'Conceal ctermbg=none'
