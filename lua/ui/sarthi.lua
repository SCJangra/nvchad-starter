require("sarthi").setup({
  window = {
    shadow = { opacity = 1, blur = 8, offset = { 0, 2 } },
    scroll_animation = {
      curve = { type = "spring", stiffness = 400, damping = 32 },
      overrides = { },
    },
  },
  cursor_animation = {
    trail = 1,
    curve = { type = "ease_out", duration = 160 },
    overrides = {
      {
        columns = { min = 0, max = 2 },
        curve = { type = "ease_out", duration = 40 },
      },
      {
        modes = { "i", "c" },
        curve = { type = "none" }
      }
    },
  },
  underline = { offset = 2, ink_gaps = 1 },
})
