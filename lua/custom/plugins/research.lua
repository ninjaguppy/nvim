-- research.nvim: installed from GitHub (private: ninjaguppy/research-nvim).
-- dev = true + lazy's dev.path in init.lua: on a machine with ~/code/research-nvim,
-- lazy uses that local checkout instead of the clone.
return {
  {
    url = "git@github.com:ninjaguppy/research-nvim.git", -- ssh: private repo, uses your key
    dev = true,
    lazy = false,
    dependencies = { "folke/snacks.nvim" }, -- picker with preview (falls back to vim.ui.select)
    config = function()
      require("research").setup({
        -- defaults: bib = "~/refs/refs.bib", papers = "~/refs/papers", dry_run = true
      })
    end,
  },
}
