return {
  {
    'lervag/vimtex',
    --    ft = { 'markdown', 'tex' }
    lazy = false
  },
  {
    --'KeitaNakamura/tex-conceal.vim',
    --init = function()
    --vim.opt.conceallevel = 1
    --vim.g.tex_conceal = 'abdmg'
    -- hi Conceal ctermbg=none
    --end,
  },
  {
    "krissen/snacks-bibtex.nvim",
    dependencies = { "folke/snacks.nvim" },
    opts = {

      -- optional overrides (see below)
      global_files = { "~/refs/refs.bib" }, -- ~/refs survives the milkbook cutover
      format = " \\cite{%s}",
      local_bib = {
        enabled = true,
        target = "references.bib", -- local file for each project
        auto_add = true,       -- automatically copy entry on insert
        create_if_missing = true, -- create the file if it doesn't exist
      },

      display = {
        preview_fields = { "author", "year", "title" },
        preview_fields_separator = " • ", -- customize the separator between fields
      }
    },
    keys = {
      {
        "<leader>lc",
        function()
          require("snacks-bibtex").bibtex()
        end,
        desc = "BibTeX citations (Snacks)",
      },
    },
  },


  {
    'micangl/cmp-vimtex',
    config = function()
      require('cmp').setup({
        sources = {
          { name = 'vimtex', },
        },
      })
    end
  }
}
