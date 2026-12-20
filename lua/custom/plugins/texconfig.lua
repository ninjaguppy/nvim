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

      -- Keep vimtex's insert-mode mappings out of the way of LuaSnip.
      vim.g.vimtex_imaps_enabled = false
      vim.g.tex_conceal = 'abdmg'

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


}
