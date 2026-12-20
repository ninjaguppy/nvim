return {
  {
    'lervag/vimtex',
    --    ft = { 'markdown', 'tex' }
    lazy = false,
    -- Set before vimtex loads: it reads these once, on the first tex buffer.
    init = function()
      -- SyncTeX with sioyek. <localleader>lv = forward search (jump the PDF to
      -- the cursor). Inverse search: in sioyek press <F4> (synctex mode), then
      -- right-click the PDF to jump here. vimtex passes sioyek the inverse-search
      -- command itself, so this only works for PDFs opened from vimtex.
      vim.g.vimtex_view_method = 'sioyek'
      -- The macOS app bundle doesn't put sioyek on PATH.
      local mac_sioyek = '/Applications/sioyek.app/Contents/MacOS/sioyek'
      if vim.fn.has('mac') == 1 and vim.fn.executable('sioyek') == 0
          and vim.fn.executable(mac_sioyek) == 1 then
        vim.g.vimtex_view_sioyek_exe = mac_sioyek
      end
    end,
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
