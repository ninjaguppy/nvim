# nvim: brief for Claude Code

The user's Neovim config, for **math writing** (LaTeX with vimtex, Markdown, Obsidian-style notes, LuaSnip, Zotero citations), not for programming. Based on kickstart.nvim, plugins via lazy.nvim. Repo: `ninjaguppy/nvim` (**public**), at `~/.config/nvim` on `honeycrisp` and `crunchy-pear`. Shared rules for all projects are in `~/code/CLAUDE.md`; other dotfiles are in `~/dotfiles` (own repo, own CLAUDE.md).

## 1. Hard rules

- **The repo is public.** No secrets, tokens, IPs or private note contents in it.
- **Experiment in the `dev` worktree, not in `main`.** `~/.config/nvim-dev` is a git worktree of this repo on branch `dev`, started with `NVIM_APPNAME=nvim-dev nvim` (own plugins, state and cache). The user's daily editor (`nvim`, branch `main`) must keep working. Changes reach `main` only by merging `dev` once the user has tried them.
- **`lua/colemak.lua` is the applied keymap.** A full rewrite of it was drafted in another chat and is **not** applied; don't follow it or assume its bindings exist. Change keys only when asked.
- **Don't hard-code machine paths** (`/Users/lucaskerbs/...`, `~/math/...`) in new code. Use `vim.fn.stdpath(...)`, `~`-relative paths that exist on every machine, or a check like `vim.fn.has('mac')`.
- **Paper paths go through `~/refs`** (`~/refs/refs.bib`, `~/refs/papers/`), never `~/math/main.bib` or `~/math/papers`: `~/refs` survives the move of Zotero to `milkbook`.

## 2. Layout

- `init.lua`: kickstart base (about 820 lines): options, lazy setup, LSP/treesitter/formatters, LuaSnip setup, then `require("colemak")` at the end.
- `lua/options.lua`, `lua/keybindings.lua`, `lua/mathconfig.lua`, `lua/luasnip-helper-functions.lua`.
- `lua/git-on-exit.lua`: on quit (ExitPre), offers to commit + push repos under `~/math/notes` and `~/math/projects` (`<Enter>` commit+push, `m` message, `Z` nothing). Uses only the `github.com` remote, never Overleaf. Prompt is `confirm()`, not a float: after `ZZ`/`:x` Neovim draws no window text; noice is paused for it.
- `lua/colemak.lua`: Colemak-DH keymap (see section 4).
- `lua/custom/plugins/*.lua`: one lazy spec per file (texconfig = vimtex + snacks-bibtex, obsidian, zotcite, snacks, telescope, oil, which-key, …). `lua/custom/luasnippets/`: snippets.
- `lua/kernels/`: the user's own daily-notes / export module (`notes_dir = ~/math/notes`, template `~/math/notes/templates/template.tex`, exports in `~/math/notes/exports`).
- `lua/kickstart/plugins/`: optional kickstart extras.
- `spell/en.utf-8.add`: tracked spell list (on `main`).

## 3. Branches and what's pending

- `dev` was merged into `main` on 2026-12-20, so `main` and `dev` now hold the same work. `main` has:
  - research.nvim loaded from GitHub with `dev = true`; lazy's `dev = { path = '~/code', fallback = true }` uses the `~/code/<name>` checkout when it exists. Pattern for any new plugin of the user's: `lua/custom/plugins/research.lua`.
  - which-key `<leader>p` = [P]apers group.
  - snacks-bibtex reads `~/refs/refs.bib`.
  - luasnip paths via `stdpath('config')` (so NVIM_APPNAME configs load their own snippets).
  - nvim-treesitter pinned to `master` (this config uses the master API); latex parser not auto-installed (vimtex highlights; the parser needs the tree-sitter CLI).
  - `python3_host_prog` set only when `~/.venv/bin/python` exists.
- The merge is not pushed yet. Once it is, run `git pull` in crunchy-pear's `~/.config/nvim` and `~/.config/nvim-dev` (fast-forward `dev` to `main` there too).

## 4. Keyboard (Colemak-DH)

Applied mappings in `lua/colemak.lua` (normal, visual, operator-pending unless noted):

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
3. **Notes paths:** `lua/kernels` hard-codes `~/math/notes`. `~/math` exists on crunchy-pear but its contents may differ from honeycrisp's; ask the user where notes live on each machine before changing anything. This is also the "where do daily notes live" question in research.nvim's CLAUDE.md, so settle it once for both.
4. **Obsidian workspaces** point at `~/stacks` and `~/the-forest`; check whether they exist on crunchy-pear and make obsidian.nvim skip missing ones rather than error.
5. **crunchy-pear readiness:** after 1–4, open `nvim` there and run `:checkhealth` and `:Lazy`. crunchy-pear has Neovim 0.13, honeycrisp 0.12.6: avoid APIs newer than 0.12 or guard them.

## 6. Testing a change

- Edit in `~/.config/nvim-dev`, then `NVIM_APPNAME=nvim-dev nvim --headless "+Lazy! sync" +qa` and `NVIM_APPNAME=nvim-dev nvim --headless +checkhealth +qa` (or open a `.tex` file headless and check `:messages`) for load errors.
- For keymaps: `NVIM_APPNAME=nvim-dev nvim --headless -c 'verbose nmap <key>' +qa`.
- Then the user tries it interactively before anything is merged to `main`.
- Commit on `dev` with a message that says what and why; push only when asked.
