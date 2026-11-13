return {
  'NeogitOrg/neogit',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'sindrets/diffview.nvim',
    'nvim-telescope/telescope.nvim',
  },
  opts = {
    status = {
      recent_commit_count = 20,
    },
    integrations = {
      diffview = true,
      telescope = true,
    },
  },
  keys = {
    { '<leader>g', '<CMD>lua require("neogit").open()<CR>', desc = 'Neogit' },
  },
  config = function(_, opts)
    pcall(dofile, vim.g.base46_cache .. "neogit")
    require("neogit").setup(opts)
  end,
}
