-- git-on-exit: when quitting Neovim, offer to commit + push git repos under the
-- folders below that have uncommitted changes or unpushed commits.
-- Only the GitHub remote is used (checked, counted against, pushed to); other
-- remotes such as Overleaf are never contacted. Repos without a GitHub remote are
-- skipped. Only asks when GitHub answers (i.e. you have internet). Keys at the prompt:
--   <Enter> / c   commit everything with a timestamp message and push
--   m             type your own commit message, then commit and push
--   Z / <Esc>     quit without doing anything (skips all remaining repos)
local M = {}

M.roots = { '~/math/notes', '~/math/projects' }
M.remote_pattern = 'github%.com' -- the remote whose push URL matches this is the one used
M.timeout_ms = 4000 -- for the internet check (git ls-remote)

local function run(args, cwd, timeout)
  local env = { GIT_TERMINAL_PROMPT = '0' }
  if not vim.env.GIT_SSH_COMMAND then
    env.GIT_SSH_COMMAND = 'ssh -o BatchMode=yes -o ConnectTimeout=3'
  end
  local ok, res = pcall(function()
    return vim.system(args, { cwd = cwd, text = true, env = env }):wait(timeout)
  end)
  if not ok then return 1, '', tostring(res) end
  return res.code, vim.trim(res.stdout or ''), vim.trim(res.stderr or '')
end

local function under_root(path)
  for _, root in ipairs(M.roots) do
    local r = vim.fs.normalize(vim.fn.expand(root))
    if path == r or vim.startswith(path, r .. '/') then return true end
  end
  return false
end

-- Git toplevels (under M.roots) of the cwd and every open file.
function M.repos()
  local dirs, seen, repos = { vim.fn.getcwd() }, {}, {}
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    local name = vim.api.nvim_buf_get_name(buf)
    if vim.bo[buf].buflisted and name ~= '' and not name:match '^%a+://' then
      table.insert(dirs, vim.fs.dirname(name))
    end
  end
  for _, dir in ipairs(dirs) do
    dir = vim.fs.normalize(dir)
    if under_root(dir) and vim.fn.isdirectory(dir) == 1 then
      local code, top = run({ 'git', 'rev-parse', '--show-toplevel' }, dir, 2000)
      if code == 0 and top ~= '' and under_root(top) and not seen[top] then
        seen[top] = true
        table.insert(repos, top)
      end
    end
  end
  return repos
end

-- Name of the remote whose push URL matches M.remote_pattern, or nil.
function M.github_remote(repo)
  local code, out = run({ 'git', 'remote', '-v' }, repo, 2000)
  if code ~= 0 then return nil end
  for line in out:gmatch '[^\n]+' do
    local name, url = line:match '^(%S+)%s+(%S+)%s+%(push%)$'
    if name and url:match(M.remote_pattern) then return name end
  end
end

-- { remote, target = branch name on GitHub, changed = n files, ahead = n commits }
-- or nil (no GitHub remote, detached HEAD, not a repo).
function M.status(repo)
  local remote = M.github_remote(repo)
  if not remote then return nil end
  local code, branch = run({ 'git', 'symbolic-ref', '--short', '-q', 'HEAD' }, repo, 2000)
  if code ~= 0 or branch == '' then return nil end
  local st = { remote = remote, target = branch, changed = 0, ahead = 0 }
  -- If the branch tracks a GitHub branch with another name, push to that one.
  local ucode, up = run({ 'git', 'rev-parse', '--abbrev-ref', '--symbolic-full-name', '@{u}' }, repo, 2000)
  if ucode == 0 and vim.startswith(up, remote .. '/') then st.target = up:sub(#remote + 2) end
  local _, out = run({ 'git', 'status', '--porcelain' }, repo, 3000)
  for _ in out:gmatch '[^\n]+' do st.changed = st.changed + 1 end
  -- Commits on HEAD that no GitHub branch has (as of the last fetch/push).
  local _, n = run({ 'git', 'rev-list', '--count', 'HEAD', '--not', '--remotes=' .. remote }, repo, 3000)
  st.ahead = tonumber(n) or 0
  return st
end

function M.online(repo, remote)
  local code = run({ 'git', 'ls-remote', '--quiet', remote, 'HEAD' }, repo, M.timeout_ms)
  return code == 0
end

-- Ask with confirm(): returns the 1-based choice, 0 for <Esc>. <Enter> picks the first.
-- (Not a float: after ZZ / :x, Neovim draws no window text until it exits; only
-- the message line works.)
local function ask(msg, choices)
  local ok, n = pcall(vim.fn.confirm, msg, table.concat(choices, '\n'), 1)
  return ok and n or 0
end

local function plural(n, word) return n .. ' ' .. word .. (n == 1 and '' or 's') end

local function commit_and_push(repo, st, msg)
  local steps = {}
  if st.changed > 0 then
    table.insert(steps, { 'git', 'add', '-A' })
    table.insert(steps, { 'git', 'commit', '-q', '-m', msg })
  end
  table.insert(steps, { 'git', 'push', '-q', st.remote, 'HEAD:refs/heads/' .. st.target })
  for _, args in ipairs(steps) do
    local code, out, err = run(args, repo, 60000)
    if code ~= 0 then
      ask(table.concat(args, ' ') .. ' failed:\n' .. (err ~= '' and err or out), { '&OK' })
      return
    end
  end
  vim.api.nvim_echo({ { 'git-on-exit: pushed ' .. vim.fn.fnamemodify(repo, ':~') .. ' to ' .. st.remote, 'MoreMsg' } }, false, {})
  vim.cmd.redraw()
end

function M.on_exit()
  if #vim.api.nvim_list_uis() == 0 then return end -- headless: never block
  -- Unsaved buffers: the quit will be refused (or is :qa!, discarding them); don't ask.
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[b].buflisted and vim.bo[b].modified then return end
  end
  for _, repo in ipairs(M.repos()) do
    local st = M.status(repo)
    if st and (st.changed > 0 or st.ahead > 0) and M.online(repo, st.remote) then
      local what = {}
      if st.changed > 0 then table.insert(what, plural(st.changed, 'changed file')) end
      if st.ahead > 0 then table.insert(what, plural(st.ahead, 'unpushed commit')) end
      local msg = vim.fn.fnamemodify(repo, ':~') .. ': ' .. table.concat(what, ', ') .. ' (GitHub: ' .. st.remote .. ')'
      local choice
      if st.changed > 0 then
        choice = ask(msg, { '&Commit + push', '&Message', '&Z quit' })
      else
        choice = ask(msg, { '&Push', '&Z quit' })
        if choice == 2 then choice = 3 end -- second button here is Z
      end
      if choice == 1 then
        commit_and_push(repo, st, os.date '%Y-%m-%d %H:%M' .. ' (' .. vim.uv.os_gethostname() .. ')')
      elseif choice == 2 then
        local ok, text = pcall(vim.fn.input, 'Commit message: ')
        if ok and vim.trim(text) ~= '' then commit_and_push(repo, st, text) end
      else
        return -- Z, n, q, <Esc>, anything else: leave everything as is
      end
    end
  end
end

function M.setup()
  vim.api.nvim_create_autocmd('ExitPre', {
    group = vim.api.nvim_create_augroup('git-on-exit', { clear = true }),
    callback = function()
      -- noice defers drawing until Neovim is idle, which never happens while we
      -- wait for a key; switch it off for the prompt (it does so itself on exit).
      local noice = package.loaded['noice']
      local noice_on = noice and require('noice.config').is_running()
      if noice_on then pcall(noice.disable) end
      local ok, err = pcall(M.on_exit)
      if noice_on then pcall(noice.enable) end
      if not ok then vim.api.nvim_echo({ { 'git-on-exit: ' .. tostring(err), 'ErrorMsg' } }, true, {}) end
    end,
  })
end

return M
