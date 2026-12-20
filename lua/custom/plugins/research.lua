-- research.nvim, loaded from the local checkout (dev branch only for now).
return {
  {
    dir = "~/code/research-nvim",
    name = "research.nvim",
    dev = true,
    lazy = false,
    config = function()
      require("research").setup({
        -- defaults: bib = "~/refs/refs.bib", papers = "~/refs/papers"
      })
    end,
  },
}
