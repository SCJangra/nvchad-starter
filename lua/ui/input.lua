local api = vim.api
local fn  = vim.fn
local map = vim.keymap.set
local cmd = vim.cmd

local ns = api.nvim_create_namespace("ui.input")

local function get_input_win_layout(scope)
  local layout = {}
  layout.external = true
  layout.width = 50
  layout.height = 1
  layout.style = "minimal"
  layout.border = "none"

  layout.sarthi = {}
  layout.sarthi.place = {}

  if scope == "cursor" then
    layout.sarthi.place.relative = "cursor"
    layout.sarthi.place.row = 1
    layout.sarthi.place.col = 0
  else
    layout.sarthi.place.relative = "editor"
    layout.sarthi.place.row = math.floor((vim.o.lines - layout.height) / 8)
    layout.sarthi.place.col = math.floor((vim.o.columns - layout.width) / 2)
  end

  return layout
end

local function create_buf(default, prompt)
  local buf = api.nvim_create_buf(false, true)

  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].swapfile = false
  vim.bo[buf].buftype = "prompt"

  fn.prompt_setprompt(buf, "") -- before the default, as it rewrites the prompt line

  api.nvim_buf_set_lines(buf, 0, -1, false, { default })

  -- The prompt as a placeholder: drawn over the line whenever it is empty
  local function placeholder()
    api.nvim_buf_clear_namespace(buf, ns, 0, -1)
    if api.nvim_buf_get_lines(buf, 0, 1, false)[1] == "" then
      api.nvim_buf_set_extmark(buf, ns, 0, 0, { virt_text = { { prompt, "Comment" } }, virt_text_pos = "overlay" })
    end
  end

  placeholder()
  api.nvim_buf_attach(buf, false, { on_lines = placeholder })

  return buf
end

local function create_win(buf, layout)
  local open_win = require("sarthi").api.nvim_open_win

  layout.sarthi.padding = {
    enabled = true,
    size = 8
  }

  local win = open_win(buf, true, layout)
  vim.wo[win].winhighlight = "Normal:NormalFloat,FloatBorder:NormalFloat"

  return win
end

---@diagnostic disable-next-line: duplicate-set-field
vim.ui.input = function (opts, on_confirm)
  local prompt = opts.prompt or ""
  local default = opts.default or ""
  local scope = opts.scope or "editor"

  local input_buf = create_buf(default, prompt)
  local input_win = create_win(input_buf, get_input_win_layout(scope))

  local done = false
  local function callback(input)
    if done then return end
    done = true
    cmd.stopinsert()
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
