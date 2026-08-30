local colors = require("colors")

local M = {}

M.item = sbar.add("item", "front_app", {
  position = "left",
  label = {
    font = "JetBrainsMono Nerd Font:Bold:12.0",
    color = colors.FG,
  },
  background = {
    color = colors.BG_CONTAINER,
    corner_radius = 6,
    height = 24,
    border_color = colors.BORDER,
    border_width = 1,
    drawing = true,
  },
  padding_left = 4,
  padding_right = 4,
})

return M
