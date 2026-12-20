return {
  "preservim/vim-markdown",
  --  ft = { "markdown" },
  dependencies = {
    'godlygeek/tabular'
  },
  enabled = true,
  init = function()
    vim.g.vim_markdown_folding_disabled = 1
    vim.g.vim_markdown_frontmatter = 1
    vim.g.vim_markdown_math = 1 -- plays nice with latex
  end,
}
