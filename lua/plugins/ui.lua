-- Look and feel: colorscheme, statusline, which-key, noice (cmdline popup
-- and messages; notifications go to the snacks notifier).
return {
  {
    'rebelot/kanagawa.nvim',
    name = 'kanagawa',
    priority = 1000, -- load before the other start plugins
    config = function()
      require('kanagawa').setup {
        styles = {
          transparency = false,
        },
      }
      vim.cmd.colorscheme 'kanagawa'
      vim.cmd.hi 'Comment gui=none'
    end,
  },
  { 'rose-pine/neovim', name = 'rose-pine', lazy = true }, -- alternative (:colorscheme rose-pine)

  'nvim-tree/nvim-web-devicons',

  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {},
  },

  -- Highlight TODO, NOTE, etc. in comments
  { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },

  {                     -- Useful plugin to show you pending keybinds.
    'folke/which-key.nvim',
    event = 'VimEnter', -- Sets the loading event to 'VimEnter'
    config = function() -- This is the function that runs, AFTER loading
      require('which-key').setup()

      -- Document existing key chains
      require('which-key').add {
        { "<leader>b",  group = "[B]uffers" },
        { "<leader>b_", hidden = true },
        { "<leader>c",  group = "[C]ode" },
        { "<leader>c_", hidden = true },
        { "<leader>d",  group = "[D]ocument" },
        { "<leader>d_", hidden = true },
        { "<leader>f",  group = "[F]ile" },
        { "<leader>f_", hidden = true },
        { "<leader>h",  group = "Git [H]unk" },
        { "<leader>h_", hidden = true },
        { "<leader>n",  group = "[N]otes" },
        { "<leader>n_", hidden = true },
        { "<leader>o",  group = "[O]mniFocus" },
        { "<leader>o_", hidden = true },
        { "<leader>p",  group = "[P]apers" },
        { "<leader>p_", hidden = true },
        { "<leader>r",  group = "[R]ename" },
        { "<leader>r_", hidden = true },
        { "<leader>s",  group = "[S]earch" },
        { "<leader>s_", hidden = true },
        { "<leader>t",  group = "[T]oggle" },
        { "<leader>t_", hidden = true },
        { "<leader>w",  group = "[W]indow" },
        { "<leader>w_", hidden = true },
      }
      -- visual mode
      require('which-key').add({
        { "<leader>h", desc = "Git [H]unk", mode = "v" },
      })
    end,
  },

  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      -- vim.notify is left to the snacks notifier (lua/custom/plugins/snacks.lua)
      notify = { enabled = false },
      lsp = {
        -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true, -- requires hrsh7th/nvim-cmp
        },
      },
      views = {
        cmdline_popup = {
          position = {
            row = 12,
            col = "50%",
          },
          size = {
            width = 60,
            height = "auto",
          },
        },
        popupmenu = {
          relative = "editor",
          position = {
            row = 8,
            col = "50%",
          },
          size = {
            width = 60,
            height = 10,
          },
          border = {
            style = "rounded",
            padding = { 0, 1 },
          },
          win_options = {
            winhighlight = { Normal = "Normal", FloatBorder = "DiagnosticInfo" },
          },
        },
      },
      -- you can enable a preset for easier configuration
      presets = {
        bottom_search = true,         -- use a classic bottom cmdline for search
        --        command_palette = true,         -- position the cmdline and popupmenu together
        long_message_to_split = true, -- long messages will be sent to a split
        inc_rename = false,           -- enables an input dialog for inc-rename.nvim
        lsp_doc_border = false,       -- add a border to hover docs and signature help
      },
    },
    dependencies = {
      -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
      "MunifTanjim/nui.nvim",
    },
  },
}
