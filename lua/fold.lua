-- Text of a closed fold, like GUI editors show it: its first line, " … ", and its last line if that only closes
-- what the first opened (`}`, `),`, `end`), so `local a = {` folds to `local a = { … }`.
local M = {}

-- Row `row`'s text from byte `from` (0-based) on, in chunks highlighted like treesitter highlights them
local function chunks(bufnr, row, from)
  local text = vim.api.nvim_buf_get_lines(bufnr, row, row + 1, false)[1]
  local ok, parser = pcall(vim.treesitter.get_parser, bufnr)
  local query = ok and parser and vim.treesitter.query.get(parser:lang(), 'highlights')

  -- The highlight of each byte, later captures over earlier ones like the highlighter does
  local groups = {}
  if query then
    local tree = parser:parse({ row, row + 1 })[1]
    for id, node in query:iter_captures(tree:root(), bufnr, row, row + 1) do
      local start_row, start_col, end_row, end_col = node:range()
      local first = start_row < row and 0 or start_col
      local last = end_row > row and #text or end_col
      for col = first, last - 1 do
        groups[col] = '@' .. query.captures[id] .. '.' .. parser:lang()
      end
    end
  end

  local spaces = (' '):rep(vim.bo[bufnr].tabstop)
  local result = {}
  for col = from, #text - 1 do
    local char = text:sub(col + 1, col + 1):gsub('\t', spaces)
    local group = groups[col] or 'Folded'
    local previous = result[#result]
    if previous and previous[2] == group then
      previous[1] = previous[1] .. char
    else
      result[#result + 1] = { char, group }
    end
  end
  return result
end

-- Whether `text` only closes something: no words, or Lua's `end`
local function closes(text)
  return not text:find('%w') or text:match('^end%p*$') ~= nil
end

function M.text()
  local bufnr = vim.api.nvim_get_current_buf()
  local first, last = vim.v.foldstart - 1, vim.v.foldend - 1

  local result = chunks(bufnr, first, 0)
  result[#result + 1] = { ' ... ', 'Comment' }

  local closing = vim.api.nvim_buf_get_lines(bufnr, last, last + 1, false)[1]
  local indent = #closing:match('^%s*')
  local trimmed = closing:sub(indent + 1)
  if last > first and trimmed ~= '' and closes(trimmed) then
    vim.list_extend(result, chunks(bufnr, last, indent))
  end
  return result
end

return M
