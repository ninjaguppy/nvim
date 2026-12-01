vim.opt.conceallevel = 1
vim.opt.formatoptions = 'tcqjpw'
vim.g.tex_conceal = 'abdgm'
vim.opt.wrap = true

-- disables vimtex from fucking with my shortcuts
vim.g.vimtex_imaps_enabled = false

vim.g.tex_conceal = 'abdmg'
vim.cmd.hi "Conceal ctermbg=none"

-- Ensures that luasnip loads correctly
local ls = require("luasnip")
ls.setup({
	enable_autosnippets = true,

	store_selection_keys = "<Tab>",
})
--require("luasnip.loaders.from_lua").load({ paths = "~/.config/nvim/lua/custom/luasnippets/" }
-- Sets tab things
local o = vim.o

o.expandtab = true   -- expand tab input with spaces characters
o.smartindent = true -- syntax aware indentations for newline inserts
o.tabstop = 2        -- num of space characters per tab
o.shiftwidth = 2     -- spaces per indentation level

vim.g.vimtex_compiler_method = 'latexmk'
vim.g.vimtex_compiler_latexmk = {
	options = {
		'-pdf',
		'-shell-escape',
		'-verbose',
		'-file-line-error',
		'-synctex=1',
		'-interaction=nonstopmode',
	},
}

vim.g.vimtex_syntax_custom_cmds = {
	{
		name = 'cA',
		mathmode = true,
		conceal = true,
		concealchar = '𝒜',
	},
	{
		name = 'cB',
		mathmode = true,
		conceal = true,
		concealchar = 'ℬ',
	},
	{
		name = 'cC',
		mathmode = true,
		conceal = true,
		concealchar = '𝒞',
	},
	{
		name = 'bcD',
		mathmode = true,
		conceal = true,
		concealchar = '𝓓',
	},
	{
		name = 'cD',
		mathmode = true,
		conceal = true,
		concealchar = '𝒟',
	},
	{
		name = 'del',
		mathmode = true,
		conceal = true,
		concealchar = '∂',
	},
	{
		name = 'cbF',
		mathmode = true,
		conceal = true,
		concealchar = '𝓕',
	},
	{
		name = 'cF',
		mathmode = true,
		conceal = true,
		concealchar = '𝓕',
	},
	{
		name = 'cG',
		mathmode = true,
		conceal = true,
		concealchar = '𝒢',
	},
	{
		name = 'cH',
		mathmode = true,
		conceal = true,
		concealchar = 'ℋ',
	},
	{
		name = 'cI',
		mathmode = true,
		conceal = true,
		concealchar = 'ℐ',
	},
	{
		name = 'cL',
		mathmode = true,
		conceal = true,
		concealchar = 'ℒ',
	},
	{
		name = 'cP',
		mathmode = true,
		conceal = true,
		concealchar = '𝒫',
	},
	{
		name = 'mO',
		mathmode = true,
		conceal = true,
		concealchar = '𝒪',
	},
	{
		name = 'tmO',
		mathmode = true,
		conceal = true,
		concealchar = '𝒪',
	},
	{
		name = 'bmO',
		mathmode = true,
		conceal = true,
		concealchar = '𝓞',
	},
	{
		name = 'cS',
		mathmode = true,
		conceal = true,
		concealchar = '𝒮',
	},
	{
		name = 'cT',
		mathmode = true,
		conceal = true,
		concealchar = '𝒯',
	},
	{
		name = 'cW',
		mathmode = true,
		conceal = true,
		concealchar = '𝒲',
	},
	{
		name = 'Le',
		mathmode = true,
		conceal = true,
		concealchar = '𝔏',
	},
	{
		name = 'cZ',
		mathmode = true,
		conceal = true,
		concealchar = '𝒵',
	},
	{
		name = 'RR',
		mathmode = true,
		conceal = true,
		concealchar = 'ℝ'
	},
	{
		name = 'acts',
		mathmode = true,
		conceal = true,
		concealchar = '↷'
	},
	{
		name = 'racts',
		mathmode = true,
		conceal = true,
		concealchar = '↶'
	},
}
