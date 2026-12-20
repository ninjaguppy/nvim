-- Editor options. Leader keys are set in init.lua (before lazy loads).
local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.mouse = 'a'
opt.showmode = false -- the statusline shows it
opt.clipboard = 'unnamedplus' -- share the OS clipboard
opt.breakindent = true
opt.undofile = true
opt.ignorecase = true -- case-insensitive search unless \C or a capital letter
opt.smartcase = true
opt.signcolumn = 'yes'
opt.updatetime = 250
opt.timeoutlen = 0
opt.splitright = true
opt.splitbelow = true
opt.list = true
opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
opt.inccommand = 'split' -- preview :s as you type
opt.cursorline = true
opt.scrolloff = 12
opt.hlsearch = true

-- Writing
opt.textwidth = 80
opt.foldenable = false
opt.spell = true
-- Added words (zg/zw) live in the repo so they sync across machines
opt.spellfile = vim.fn.stdpath 'config' .. '/spell/en.utf-8.add'

-- Python provider: use ~/.venv if this machine has one, else let Neovim find python3
local venv_python = vim.fn.expand '~/.venv/bin/python'
if vim.fn.executable(venv_python) == 1 then
  vim.g.python3_host_prog = venv_python
end
