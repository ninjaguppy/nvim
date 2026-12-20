-- Helpers: lua/snippets/util.lua
local util = require('snippets.util')
local get_visual, tex_utils = util.get_visual, util.tex
local line_begin = require("luasnip.extras.expand_conditions").line_begin


return {

  -- generic environment
  s({ trig = "env", snippetType = "autosnippet" },
    fmta(
      [[
        \begin{<>}
            <>
        \end{<>}
      ]],
      {
        i(1),
        i(2),
        rep(1)
      }
    )
  ),

  -- (labeled) equation
  s({ trig = "eq", dscr = "begin equation" },
    fmta(
      [[
      \begin{equation}
          <>
      \end{equation}
      ]],
      { i(0) }
    ),
    { condition = line_begin }
  ),

  -- align environment
  s({ trig = "ali", snippetType = "autosnippet" },
    fmta(
      [[
        \begin{align*}
            <>
        \end{align*}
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
    },
    fmta(
      [[
      \[
          <>
      \]
      ]],
      { i(0) }
    ),
    { condition = line_begin }
  ),

  --inline math env
  s({
      trig = "([^%a])hh",
      regTrig = true,
      wordTrig = false,
      snippetType = "autosnippet",
    },
    fmta(
      "<>$<>$",
      {
        f(function(_, snip) return snip.captures[1] end),
        d(1, get_visual),
      }
    ),
    { condition = tex_utils.in_text }
  ),

  --inline math at beginning of line
  s({
      trig = "hh",
      snippetType = "autosnippet",
    },
    fmta(
      "$<>$",
      { i(0) }
    ),
    { condition = line_begin }
  ),
}
