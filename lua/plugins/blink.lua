-- Merged over nvchad.blink.lazyspec, imported in init.lua
-- <Tab>/<S-Tab> are left to llama.vim (see llama.lua): blink setting them on InsertEnter would take them over,
-- and llama.vim removing its own maps when a suggestion hides would remove blink's with them.
local opts = {
  keymap = {
    ['<Tab>']   = false,
    ['<S-Tab>'] = false,
    ['<C-j>']   = { 'snippet_forward', 'fallback' },
    ['<C-k>']   = { 'snippet_backward', 'fallback' },
  },
}

return {
  'saghen/blink.cmp',
  opts = opts,
}
