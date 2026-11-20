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

    -- Title and border link to telescope and blink groups (hl_add in chadrc); load their
    -- highlights here since those plugins may not have loaded yet
    dofile(vim.g.base46_cache .. "telescope")
    dofile(vim.g.base46_cache .. "blink")
  end
}
