-- Markdown gets every tex snippet (ls.filetype_extend in the LuaSnip spec).
-- These replace the tex versions that would write \[ ... \]: markdown math
-- needs $$ ... $$. priority > 1000 makes them win over the tex ones.
local line_begin = require("luasnip.extras.expand_conditions").line_begin

return {
  -- align environment
  s({ trig = "ali", snippetType = "autosnippet", priority = 2000 },
    fmta(
      [[
        $$
        \begin{align*}
            <>
        \end{align*}
        $$
      ]],
      {
        i(1),
      }
    ),
    { condition = line_begin }
  ),

  -- generic display math
  s({
      trig = "dm",
      snippetType = "autosnippet",
      priority = 2000,
    },
    fmta(
      [[
      $$
          <>
      $$
      ]],
      { i(0) }
    ),
    { condition = line_begin }
  ),
}
