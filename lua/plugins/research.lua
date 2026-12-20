-- research.nvim: installed from GitHub (private: ninjaguppy/math-research-nvim).
-- dev = true + lazy's dev.path in init.lua: on a machine with ~/code/math-research-nvim,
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
        llm = { model = "qwen3.5:9b" }, -- local Ollama (crunchy-pear; tunnel on honeycrisp)
        keymaps = { today = "<leader>nn" },
      })
    end,
  },
}
