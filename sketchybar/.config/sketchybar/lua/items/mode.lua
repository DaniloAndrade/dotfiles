local colors = require("colors")
local icons = require("icons")

local M = {}

M.item = sbar.add("item", "aerospace_mode", {
  position = "left",
  icon = {
    string = icons.MODE_MAIN,
    font = "JetBrainsMono Nerd Font:Bold:12.0",
    color = colors.ACCENT,
  },
  label = {
    string = "MAIN",
    font = "JetBrainsMono Nerd Font:Bold:11.5",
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
  padding_left = 8,
  padding_right = 4,
  -- Popup usado pelo aerocheat (~/workspace/aerocheat, fora deste repo) —
  -- ele adiciona/remove os itens do popup e alterna popup.drawing direto
  -- via `sketchybar --set aerospace_mode ...` a partir do próprio
  -- on-mode-changed do AeroSpace. Manter nome do item e estes campos.
  popup = {
    background = {
      color = colors.BG,
      corner_radius = 8,
      border_color = colors.BORDER_ACTIVE,
      border_width = 1,
    },
    height = 30,
  },
})

return M
