local opts = {
  signs = {
    add          = { text = '▌' },
    change       = { text = '▌' },
    untracked    = { text = '🮌' },
    delete       = { text = "󰍵" },
    topdelete    = { text = '‾' },
    changedelete = { text = "󱕖" },
  },
  word_diff               = false,
  current_line_blame      = true,
  current_line_blame_opts = { delay = 100, }
}

return {
  'lewis6991/gitsigns.nvim',
  opts = opts,
}
