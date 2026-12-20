return {
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",       -- required
      "sindrets/diffview.nvim",      -- optional - Diff integration
      -- (no telescope: it is disabled here; neogit falls back to vim.ui.select,
      -- which snacks provides)
    },
    config = true
  },
}
