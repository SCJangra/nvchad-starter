-- Uncomment to enable default keymappings
-- require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set
local ui = vim.ui
local api = vim.api
local g = vim.g

-- Window movement
map('n', '<C-h>', '<C-w>h', { desc = 'Window left' })
map('n', '<C-l>', '<C-w>l', { desc = 'Window right' })
map('n', '<C-j>', '<C-w>j', { desc = 'Window down' })
map('n', '<C-k>', '<C-w>k', { desc = 'Window up' })
map('t', '<C-h>', '<C-\\><C-n><C-w>h', { desc = 'Window left' })
map('t', '<C-l>', '<C-\\><C-n><C-w>l', { desc = 'Window right' })
map('t', '<C-j>', '<C-\\><C-n><C-w>j', { desc = 'Window down' })
map('t', '<C-k>', '<C-\\><C-n><C-w>k', { desc = 'Window up' })

-- Nvim
map('n', '<leader>c', function() require('nvchad.tabufline').close_buffer() end, { desc = 'Close buffer' })
map('n', '<leader>h', '<CMD>noh<CR>', { desc = 'Clear highlight' })
map('n', '<leader>q', '<CMD>q<CR>', { desc = 'Close window' })
map('n', '<leader>w', '<CMD>w<CR>', { desc = 'Save file' })
map('n', 'U', '<C-r>', { desc = 'Redo' })

-- Copy/Paste
map({'n', 'v'} , '<leader>y', '"+y', { desc = 'Yank to clipboard' })
map({'n', 'v'} , '<leader>p', '"+p', { desc = 'Pase after from clipboard' })
map({'n', 'v'} , '<leader>P', '"+P', { desc = 'Pase before from clipboard' })

-- Quick fix
map('n', '<C-n>', '<CMD>cnext<CR>', { desc = 'Next quick fix item' })
map('n', '<C-p>', '<CMD>cprevious<CR>', { desc = 'Previous quick fix item' })

-- Comments, with Neovim's own gc
map('n', '<leader>/', 'gcc', { remap = true, desc = 'Toggle comment' })
map('x', '<leader>/', 'gc', { remap = true, desc = 'Toggle comment' })

-- Switch tabs
map('n', '<A-h>', '<CMD>tabprevious<CR>', { desc = 'Prev tab' })
map('n', '<A-l>', '<CMD>tabnext<CR>', { desc = 'Next tab' })

-- Buffers
map("n", "L", function() require("nvchad.tabufline").next() end, { desc = "Next buffer" })
map("n", "H", function() require("nvchad.tabufline").prev() end, { desc = "Prev buffer" })

-- Telescope
map("n", "<leader>f",  "<CMD>Telescope find_files<CR>", { desc = "Find files" })
map("n", "<leader>st", "<CMD>Telescope live_grep<CR>",  { desc = "Find text" })
map("n", "<leader>sh", "<CMD>Telescope highlights<CR>", { desc = "Find highlights" })
map("n", "<leader>sp", "<CMD>Telescope resume<CR>",     { desc = "Resume previous search" })
map("v", "<leader>sv", "<CMD>Telescope grep_string<CR>",{ desc = "Grep selected" })

local grep_string = function()
  local opts = { prompt = 'Enter grep text: ' }
  local on_confirm = function(input)
    if not input then return end
    require('telescope.builtin').grep_string { search = input }
  end
  vim.ui.input(opts, on_confirm)
end
map("n", "<leader>sg", grep_string, { desc = "Grep string"})

-- NvimTree
map("n", "<leader>e", "<CMD>NvimTreeToggle<CR>", { desc = "Grep string"})

-- Sarthi
if g.sarthi then
  map('n', '<C-=>', function() require('sarthi').change_font_size(1) end, { desc = 'Increase font size' })
  map('n', '<C-->', function() require('sarthi').change_font_size(-1) end, { desc = 'Decrease font size' })
end

-- Run commands in terminal
local command = ''
local term_command = function()
  ui.input({ prompt = 'Enter command:', default = command }, function(input)
    if not input or input == '' then return end
    command = input
    api.nvim_command('terminal ' .. command)
  end)
end
map('n', '<leader>x', term_command, { desc = 'Terminal command' })
