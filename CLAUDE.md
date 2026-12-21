# nvim: brief for Claude Code

The user's Neovim config, for **math writing** (LaTeX with vimtex, Markdown, Obsidian-style notes, LuaSnip, Zotero citations), not for programming. Started from kickstart.nvim (since restructured), plugins via lazy.nvim. Repo: `ninjaguppy/nvim` (**public**), at `~/.config/nvim` on `honeycrisp` and `crunchy-pear`. Shared rules for all projects are in `~/code/CLAUDE.md`; other dotfiles are in `~/dotfiles` (own repo, own CLAUDE.md).

## 1. Hard rules

- **The repo is public.** No secrets, tokens, IPs or private note contents in it.
- **Experiment in the `dev` worktree, not in `main`.** `~/.config/nvim-dev` is a git worktree of this repo on branch `dev`, started with `NVIM_APPNAME=nvim-dev nvim` (own plugins, state and cache). The user's daily editor (`nvim`, branch `main`) must keep working. Changes reach `main` only by merging `dev` once the user has tried them.
- **`lua/config/colemak.lua` is the applied keymap.** A full rewrite of it was drafted in another chat and is **not** applied; don't follow it or assume its bindings exist. Change keys only when asked.
- **Don't hard-code machine paths** (`/Users/lucaskerbs/...`, `~/math/...`) in new code. Use `vim.fn.stdpath(...)`, `~`-relative paths that exist on every machine, or a check like `vim.fn.has('mac')`.
- **Paper paths go through `~/refs`** (`~/refs/refs.bib`, `~/refs/papers/`), never `~/math/main.bib` or `~/math/papers`: `~/refs` survives the move of Zotero to `milkbook`.

## 2. Layout

- `init.lua` (~20 lines): leader keys, then `config.options`, `config.keymaps`, `config.autocmds`, `config.lazy`, `config.autocorrect`, `config.colemak` (last, so its remaps win), `kernels.setup()`, `git-on-exit.setup()`.
- `lua/config/`: `options.lua` (all options), `keymaps.lua` (every non-plugin keymap), `autocmds.lua`, `lazy.lua` (bootstrap + `import = 'plugins'`), `autocorrect.lua` (`<C-n>` spell fix), `colemak.lua` (section 4).
- `lua/plugins/`: lazy specs grouped by concern. `completion` (nvim-cmp + LuaSnip: the one place LuaSnip is set up, plus its `<Tab>` maps), `lsp` (lua_ls via `vim.lsp.config`, lazydev, conform), `treesitter`, `editor` (mini.ai/surround/pairs, oil, sleuth, yaml), `git` (gitsigns, neogit), `ui` (kanagawa, rose-pine, lualine, which-key, noice, todo-comments), `tex` (vimtex: all `g:vimtex_*` in its `init`; snacks-bibtex), `markdown` (vim-markdown), `obsidian`, `research`, `omnifocus` (nvim-omnifocus, per-host setup: honeycrisp runs focusrelay locally, crunchy-pear reaches OmniFocus on milkbook over ssh; dry run on; logs started/finished tasks in today's note through research.nvim; which-key `<leader>o` = [O]mniFocus, shared with research.nvim), `snacks` (pickers, explorer, notifier; most `<leader>` search keys). Plugin keys live in their spec.
- `luasnippets/`: `tex/` is the snippet set; markdown extends tex (`ls.filetype_extend`), and `markdown/` holds only overrides (`$$` math) at higher priority. Shared helpers (`get_visual`, `tex_utils`): `lua/snippets/util.lua`.
- `after/ftplugin/{tex,markdown}.lua`: buffer-local options only (`vim.opt_local`). Plugin globals go in the plugin's `init`, not here: ftplugins run after the plugin has read them.
- `lua/git-on-exit.lua`: on quit (ExitPre), offers to commit + push repos under `~/math/notes` and `~/math/projects` (`<Enter>` commit+push, `m` message, `Z` nothing). Uses only the `github.com` remote, never Overleaf. Prompt is `confirm()`, not a float: after `ZZ`/`:x` Neovim draws no window text; noice is paused for it.
- `lua/kernels/`: the user's own note-export module; `setup()` registers `:ExportNote` (template `~/math/notes/templates/template.tex`, exports in `~/math/notes/exports`).
- **Daily notes live in research.nvim** (`:DailyNote`, `<leader>nn`, set in `lua/plugins/research.lua` with `notes = { dir = "~/math/notes" }`): `YYYY-MM/YYYY-MM-DD.tex` for the current month; past months (with everything in their folder, e.g. the digest's `arxiv/`) move to `archive/YYYY/MM/`. The same spec sets the arXiv digest: `interests_file = ~/math/notes/research-interests.txt`, and nightly PDFs in `~/math/notes/YYYY-MM/arxiv/`, kept forever and committed + pushed (`git = "push"`). The old `:KernelsDailyNote` is gone.
- `spell/en.utf-8.add`: tracked spell list.
- One tool per job: explorers are oil (`<leader>fo`) and the snacks explorer (`<leader>e`, `\`); notifications go to the snacks notifier (noice has `notify = false`); pickers are snacks (telescope is gone; obsidian uses mini.pick, as obsidian.nvim 3.x can't use snacks).

## 3. Branches and what's pending

- `dev` was merged into `main` on 2026-12-20, so `main` and `dev` now hold the same work. `main` has:
  - research.nvim loaded from GitHub with `dev = true`; lazy's `dev = { path = '~/code', fallback = true }` uses the `~/code/<name>` checkout when it exists. Pattern for any new plugin of the user's: `lua/plugins/research.lua`.
  - which-key `<leader>p` = [P]apers group.
  - snacks-bibtex reads `~/refs/refs.bib`.
  - luasnip paths via `stdpath('config')` (so NVIM_APPNAME configs load their own snippets).
  - nvim-treesitter pinned to `master` (this config uses the master API); latex parser not auto-installed (vimtex highlights; the parser needs the tree-sitter CLI).
  - `python3_host_prog` set only when `~/.venv/bin/python` exists.
- `dev` now also has the restructure (2026-12-20; bug fixes, snippet dedupe, plugin cleanup, init.lua split, LSP on `vim.lsp.config`), **not merged** into `main` until the user has tried it.
- The earlier merge is not pushed yet. Once it is, run `git pull` in crunchy-pear's `~/.config/nvim` and `~/.config/nvim-dev` (fast-forward `dev` to `main` there too).

## 4. Keyboard (Colemak-DH)

Applied mappings in `lua/config/colemak.lua` (normal, visual, operator-pending unless noted):

| Key | Does | Key | Does |
|---|---|---|---|
| `m n e i` | left / down / up / right | `k` / `K` | next / prev search match |
| `u` / `U` | insert / insert at line start | `l` / `L` | undo / redo (`gl` = `U`) |
| `f` / `F` | end of word / WORD | `j` | fold prefix (`z`; `jn`/`je` = `zj`/`zk`) |
| `r` (op-pending) | inner (`i`), e.g. `dr(` | `gX` `gK` `gL` | original `X` `K` `L` |

New mappings must not collide with these. Note: the left-motion line has `onoremap h h` where `onoremap m h` was probably meant (so `dm` doesn't move left); fix only if the user agrees.

## 5. Needed changes (in rough order)

1. **Push the merge and pull it on crunchy-pear** (section 3), when the user says so.
2. **research.nvim `pdf_dir`** is `~/Library/CloudStorage/Dropbox/zot`, a macOS-only path; confirm it exists on crunchy-pear (or guard it).
3. **Notes paths:** daily notes moved to research.nvim (`notes.dir`, set in `lua/plugins/research.lua`); `lua/kernels` export still hard-codes `~/math/notes`. `~/math` exists on crunchy-pear but its contents may differ from honeycrisp's; ask the user where notes live there before relying on it.
4. **Obsidian workspaces** point at `~/stacks` and `~/the-forest`; check whether they exist on crunchy-pear and make obsidian.nvim skip missing ones rather than error.
5. **crunchy-pear readiness:** after 1–4, open `nvim` there and run `:checkhealth` and `:Lazy`. crunchy-pear has Neovim 0.13, honeycrisp 0.12.6: avoid APIs newer than 0.12 or guard them.

## 6. Testing a change

- Edit in `~/.config/nvim-dev`, then `NVIM_APPNAME=nvim-dev nvim --headless "+Lazy! sync" +qa` and `NVIM_APPNAME=nvim-dev nvim --headless +checkhealth +qa` (or open a `.tex` file headless and check `:messages`) for load errors.
- For keymaps: `NVIM_APPNAME=nvim-dev nvim --headless -c 'verbose nmap <key>' +qa`.
- Then the user tries it interactively before anything is merged to `main`.
- Commit on `dev` with a message that says what and why; push only when asked.
