-- Ghost text completion from a local llama-server (http://127.0.0.1:8012, started outside Neovim)
-- <Tab> accepts it all, <S-Tab> a line, <C-l>/<C-h> cycle; these exist only while a suggestion shows.
-- Insert mode keys must not use <leader>: it is `,`, which would make every typed comma wait.
local config = {
  keymap_fim_trigger     = "",
  keymap_fim_accept_word = "",
  keymap_debug_toggle    = "",

  -- Instruct edits need a chat model, the FIM server has none
  keymap_inst_trigger  = "",
  keymap_inst_rerun    = "",
  keymap_inst_continue = "",
  keymap_inst_accept   = "",
  keymap_inst_cancel   = "",
}

return {
  'ggml-org/llama.vim',
  event = 'InsertEnter',
  -- Read once, when the plugin loads
  init = function() vim.g.llama_config = config end,
  keys = {
    { '<leader>at', '<CMD>LlamaToggleAutoFim<CR>', desc = 'Toggle AI suggestions' },
    { '<leader>ad', function() vim.fn['llama#debug_toggle']() end, desc = 'Toggle AI debug log' },
  },
}
