return {
  "rachartier/tiny-cmdline.nvim",
  event = "VeryLazy",
  opts = {
    position = {
      x = "50%",
      y = "20%",
    },
    title = {
      enabled = true,
      pos = "center",
    },
    border = "single",
    menu_col_offset = 1,
  },
  config = function(_, opts)
    opts.on_reposition = require("tiny-cmdline").adapters.blink
    require("tiny-cmdline").setup(opts)

    -- Title links to a telescope group (hl_add in chadrc); load its highlights here since
    -- telescope may not have loaded yet
    dofile(vim.g.base46_cache .. "telescope")
  end
}
