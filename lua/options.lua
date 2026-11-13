require "nvchad.options"

-- add yours here!

local o = vim.o
local g = vim.g

-- Font
 o.guifont = "Iosevka,Symbols Nerd Font:h14"

-- Folds: from treesitter, or from the language server without it (see autocmds.lua), all open at first
o.foldmethod = 'expr'
o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
o.foldtext = "v:lua.require'fold'.text()" -- `local a = { … }`
o.foldlevel = 99
o.foldlevelstart = 99
o.foldcolumn = '1'
o.fillchars = [[eob: ,fold: ,foldopen:󰧗,foldsep: ,foldclose:󰧛]]

o.whichwrap = '<,>,[,],b,s'
o.scrolloff = 10

o.signcolumn = "yes"

o.cmdheight = 0

-- Disable borders globally
o.winborder = "none"

-- Enable .editorconfig
g.editorconfig = true
