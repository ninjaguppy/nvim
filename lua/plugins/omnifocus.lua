-- nvim-omnifocus: installed from GitHub (private: ninjaguppy/nvim-omnifocus).
-- dev = true + lazy's dev.path in lua/config/lazy.lua: on a machine with ~/code/nvim-omnifocus,
-- lazy uses that local checkout instead of the clone.
-- Commands: :OmniFocus now | deep | inbox | stalled | capture[!] [text] | new | dryrun |
-- sync | link | project | review[!] | health; :checkhealth omnifocus.
return {
  {
    url = "git@github.com:ninjaguppy/nvim-omnifocus.git", -- ssh: private repo, uses your key
    dev = true,
    lazy = false,
    dependencies = { "folke/snacks.nvim" }, -- picker (falls back to vim.ui.select)
    config = function()
      -- `% started: <task> (of:<id>)` / `% finished: …` at the end of today's note.
      local function log_in_today_note(what, t)
        local ok, research = pcall(require, "research")
        if not (ok and research.notes and research.notes.append_today) then return end
        local name = (t.name or ""):gsub("%s+", " ")
        local project = t.project and t.project ~= "" and (" [" .. t.project .. "]") or ""
        research.notes.append_today({ ("%% %s: %s%s (of:%s)"):format(what, name, project, t.id) })
      end
      require("omnifocus").setup({
        backend = "relay", -- FocusRelay reads/edits; Omni Automation (scripts/of.js) creates etc.
        dry_run = true, -- writes are only logged (~/.local/state/nvim-omnifocus/writes.log); :OmniFocus dryrun off
        review = { model = "gemma4:26b" }, -- weekly review summary, local Ollama only
        ask = { model = "gemma4:26b" }, -- "ask the model" in the task menu, local Ollama only
        -- Starting (Deep's "Start", :OmniFocus next) and finishing (any real completion) a
        -- task leave a comment line in today's daily note through research.nvim.
        on_start = function(t) log_in_today_note("started", t) end,
        -- Finishing a reading task (cite: line) also tags its paper _keep in Zotero.
        on_finish = function(t)
          log_in_today_note("finished", t)
          local ok, research = pcall(require, "research")
          if ok and research.reading_finished then research.reading_finished(t) end
        end,
        -- <leader>o = OmniFocus + todos. research.nvim maps the rest of the tree:
        -- ot/oT add a todo (tracked/local), os/oS search todos, ol link line, og go to link;
        -- <C-t> in insert mode (.tex) inserts \todo{}. Inside task lists a one-key menu does
        -- complete/flag/defer/... so no per-action keys.
        keymaps = {
          now = "<leader>on", -- flagged or due within 3 days
          deep = "<leader>od",
          inbox = "<leader>oi",
          capture = "<leader>oc",
          review = "<leader>or",
          sync = "<leader>oy", -- \todo sync for this .tex buffer
          project = "<leader>op", -- this manuscript's project tasks
          link = "<leader>om", -- link this manuscript to a project
          next = "<leader>oN", -- this manuscript's next action, then its successor
          ["sync all"] = "<leader>oY", -- \todo sync across all the notes (todo.all)
          -- review! and stalled stay commands only (setup review 2026-12-29: fewer keys)
          -- capture (<leader>oc) also works in visual mode: the selection becomes the task.
        },
        hosts = {
          Mac = { -- honeycrisp: its own OmniFocus; Ollama on crunchy-pear through a tunnel
            host = "local",
            focusrelay = "/opt/homebrew/bin/focusrelay",
            ask = { tunnel = { "ssh", "-fN", "-o", "ExitOnForwardFailure=yes", "-L", "11434:localhost:11434", "crunchy-pear" } },
          },
          ["crunchy-pear"] = { host = "milkbook" }, -- OmniFocus on milkbook over ssh; Ollama is local
        },
      })
    end,
  },
}
