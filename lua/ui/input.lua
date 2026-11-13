local api = vim.api
local g   = vim.g
local fn  = vim.fn
local map = vim.keymap.set
local cmd = vim.cmd


local function get_title_win_layout(title, scope)
  local layout = {}
  layout.width = math.max(50, fn.strdisplaywidth(title))
  layout.height = 1
  layout.style = "minimal"

  if scope == "cursor" then
    layout.relative = "cursor"
    layout.row = 1
    layout.col = 0
  else
    layout.relative = "editor"
    layout.row = math.floor((vim.o.lines - layout.height) / 8)
    layout.col = math.floor((vim.o.columns - layout.width) / 2)
  end

  return layout
end

local function get_input_win_layout(title_win, title_win_layout)
  return {
    relative = "win",
    win = title_win,
    width = title_win_layout.width,
    height = title_win_layout.height,
    row = 1,
    col = g.sarthi and 0 or -1,
    style = "minimal"
  }
end

local function create_buf(default, is_input)
  local buf = api.nvim_create_buf(false, true)

  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].swapfile = false

  if is_input then
    vim.bo[buf].buftype = "prompt"
    api.nvim_buf_set_lines(buf, 0, -1, false, { default })
    fn.prompt_setprompt(buf, "")
  else
    api.nvim_buf_set_lines(buf, 0, -1, false, { default })
    vim.bo[buf].modifiable = false
  end

  return buf
end

local function create_win(buf, layout, is_input)
  local open_win = g.sarthi and require("sarthi").api.nvim_open_win or api.nvim_open_win

  if g.sarthi then
    local padding = 8

    layout.sarthi = {
      padding = {
        enabled = true,
        size = is_input and padding or { right = padding, left = padding }
      }
    }
  else
    layout.border = is_input
      and { " ", " ", " ", " ", " ", " ", " ", " " }
      or  { "", "", "", " ", "", "", "", " " }
  end

  local win = is_input
    and open_win(buf, true, layout)
    or  open_win(buf, false, layout)

  if is_input then
    vim.wo[win].winhighlight = "Normal:NormalFloat,FloatBorder:NormalFloat"
  else
    vim.wo[win].winhighlight = "Normal:StatusLine,FloatBorder:StatusLine"
  end

  return win
end

---@diagnostic disable-next-line: duplicate-set-field
vim.ui.input = function (opts, on_confirm)
  local prompt = opts.prompt or ""
  local default = opts.default or ""
  local scope = opts.scope or "editor"

  local title_buf = create_buf(prompt, false)
  local input_buf = create_buf(default, true)

  local title_win_layout = get_title_win_layout(prompt, scope)
  local title_win        = create_win(title_buf, title_win_layout, false)

  local input_win_layout = get_input_win_layout(title_win, title_win_layout)
  local input_win        = create_win(input_buf, input_win_layout, true)

  local done = false
  local function callback(input)
    if done then return end
    done = true
    cmd.stopinsert()
    if api.nvim_win_is_valid(title_win) then api.nvim_win_close(title_win, true) end
    if api.nvim_win_is_valid(input_win) then api.nvim_win_close(input_win, true) end
    on_confirm(input)
  end

  map("n", "<ESC>", callback, { buffer = input_buf })
  fn.prompt_setcallback(input_buf, callback)
  fn.prompt_setinterrupt(input_buf, callback)
  cmd.startinsert({ bang = true })

  -- Closed another way, e.g. :q: cancelled, after Neovim is done closing it
  api.nvim_create_autocmd("WinClosed", {
    pattern = tostring(input_win),
    once = true,
    callback = function() vim.schedule(callback) end,
  })
end
