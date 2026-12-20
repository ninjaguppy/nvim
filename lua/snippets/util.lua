-- Helpers shared by the snippet files in luasnippets/.
local M = {}

local ls = require('luasnip')
local sn = ls.snippet_node
local i = ls.insert_node

-- For visual-selection snippets: the text that was selected with
-- store_selection_keys (<Tab>), or an empty insert node.
function M.get_visual(args, parent)
  if #parent.snippet.env.LS_SELECT_RAW > 0 then
    return sn(nil, i(1, parent.snippet.env.LS_SELECT_RAW))
  else
    return sn(nil, i(1, ''))
  end
end

-- Context checks (they use vimtex's syntax and environment detection).
local tex = {}
tex.in_mathzone = function() -- math context detection
  return vim.fn['vimtex#syntax#in_mathzone']() == 1
end
tex.in_text = function()
  return not tex.in_mathzone()
end
tex.in_comment = function() -- comment detection
  return vim.fn['vimtex#syntax#in_comment']() == 1
end
tex.in_env = function(name) -- generic environment detection
  local is_inside = vim.fn['vimtex#env#is_inside'](name)
  return (is_inside[1] > 0 and is_inside[2] > 0)
end
tex.in_equation = function()
  return tex.in_env('equation')
end
tex.in_itemize = function()
  return tex.in_env('itemize')
end
tex.in_tikz = function()
  return tex.in_env('tikzpicture')
end
M.tex = tex

return M
