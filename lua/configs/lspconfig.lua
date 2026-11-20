local map = vim.keymap.set
local lsp = vim.lsp
local diagnostic = vim.diagnostic

local lspconfig = require("nvchad.configs.lspconfig")

lspconfig.on_attach = function (_, bufnr)
  local opts = function(desc) return { buffer = bufnr, desc = "LSP " .. desc } end

  map("n", "gd",         lsp.buf.definition, opts "go to declaration")
  map("n", "gD",         lsp.buf.declaration, opts "go to declaration")
  map("n", "<leader>lr", lsp.buf.rename, opts "rename")
  map("n", "<leader>la", lsp.buf.code_action, opts "code action")
  map("n", "<leader>ll", diagnostic.open_float, opts "show line diagnostic")
  map("n", "<leader>lj", function() diagnostic.jump { count = 1, float = true } end, opts "go to next diagnostic")
  map("n", "<leader>lk", function() diagnostic.jump { count = -1, float = true } end, opts "go to prev diagnostic")
end

lspconfig.defaults()

local servers = { "html", "cssls", "rust_analyzer", "wgsl_analyzer", "pyright" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
