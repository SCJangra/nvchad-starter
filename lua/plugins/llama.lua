-- Ghost text completion from a local llama-server (http://127.0.0.1:8012, started outside Neovim)
-- <C-l> accepts it all, <S-Tab> a line, <M-j>/<M-k> cycle; these exist only while a suggestion shows.
-- Insert mode keys must not use <leader>: it is `,`, which would make every typed comma wait.
local config = {
  keymap_fim_trigger     = "",
  keymap_fim_accept_word = "",
  keymap_debug_toggle    = "",
  show_info              = 0,        -- no stats after the suggestion
  stop_strings_fim       = { "\n" }, -- one line only: more are drawn as virt_lines, pushing the code below down

  -- <Tab> stays a plain Tab, so accepting takes <C-l> and cycling moves to <M-j>/<M-k>
  keymap_fim_accept_full = "<C-l>",
  keymap_fim_next        = "<M-j>",
  keymap_fim_prev        = "<M-k>",

  -- Instruct edits need a chat model, the FIM server has none
  keymap_inst_trigger    = "",
  keymap_inst_rerun      = "",
  keymap_inst_continue   = "",
  keymap_inst_accept     = "",
  keymap_inst_cancel     = "",
}

return {
  'ggml-org/llama.vim',
  event = 'InsertEnter',
  enabled = false,
  -- Read once, when the plugin loads
  init = function() vim.g.llama_config = config end,
  keys = {
    { '<leader>Lt', '<CMD>LlamaToggleAutoFim<CR>',                 desc = 'Toggle AI suggestions' },
    { '<leader>Ld', function() vim.fn['llama#debug_toggle']() end, desc = 'Toggle AI debug log' },
  },
}
