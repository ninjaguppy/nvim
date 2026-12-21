-- research.nvim: installed from GitHub (private: ninjaguppy/math-research-nvim).
-- dev = true + lazy's dev.path in lua/config/lazy.lua: on a machine with ~/code/math-research-nvim,
-- lazy uses that local checkout instead of the clone.
return {
  {
    url = "git@github.com:ninjaguppy/math-research-nvim.git", -- ssh: private repo, uses your key
    dev = true,
    lazy = false,
    dependencies = { "folke/snacks.nvim" }, -- picker with preview (falls back to vim.ui.select)
    config = function()
      require("research").setup({
        -- defaults: bib = "~/refs/refs.bib", papers = "~/refs/papers", dry_run = true
        pdf_dir = "~/Library/CloudStorage/Dropbox/zot", -- ZotMoov's folder: :Triage checks it for duplicates
        notes = { dir = "~/math/notes" }, -- daily notes: :DailyNote, <leader>nn
        llm = { model = "gemma4:26b" }, -- local Ollama on crunchy-pear (tunnel on honeycrisp); or "qwen3.6:35b-a3b"
        digest = {
          categories = { "math.GT", "math.GR", "math.DS", "math.GN", "math.MG" },
          interests_file = "~/math/notes/research-interests.txt", -- private notes repo; used for ranking
          -- nightly PDFs (crunchy-pear): one folder per month in the notes repo, committed + pushed
          pdf = { dir = "~/math/notes/%Y-%m/arxiv", keep_days = false, git = "push" },
        },
        keymaps = { today = "<leader>nn", digest = "<leader>pd" },
      })
    end,
  },
}
