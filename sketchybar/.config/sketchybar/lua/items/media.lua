local colors = require("colors")

local M = {}

M.item = sbar.add("item", "media", {
  position = "center",
  icon = { font = "JetBrainsMono Nerd Font:Bold:13.0" },
  label = {
    font = "JetBrainsMono Nerd Font:Medium:12.0",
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
  padding_left = 3,
  padding_right = 3,
})

return M
