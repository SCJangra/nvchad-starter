return {
  'coder/claudecode.nvim',
  cmd = {
    'ClaudeCode',
    'ClaudeCodeFocus',
    'ClaudeCodeSend',
    'ClaudeCodeAdd',
    'ClaudeCodeDiffAccept',
    'ClaudeCodeDiffDeny',
  },
  opts = {
    terminal = {
      provider = 'native',
      split_side = 'right',
      split_width_percentage = 0.35,
    },
  },
  keys = {
    { '<leader>ac', '<CMD>ClaudeCode<CR>', desc = 'Toggle Claude' },
    { '<leader>af', '<CMD>ClaudeCodeFocus<CR>', desc = 'Focus Claude' },
    { '<leader>ab', '<CMD>ClaudeCodeAdd %<CR>', desc = 'Add buffer to Claude' },
    { '<leader>as', '<CMD>ClaudeCodeSend<CR>', mode = 'v', desc = 'Send selection to Claude' },
    { '<leader>aa', '<CMD>ClaudeCodeDiffAccept<CR>', desc = 'Accept Claude diff' },
    { '<leader>ad', '<CMD>ClaudeCodeDiffDeny<CR>', desc = 'Deny Claude diff' },
  },
}
