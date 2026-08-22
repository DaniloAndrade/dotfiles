local colors = require("colors")
local icons = require("icons")

local WORKSPACES = { "DEV", "WEB", "COMM", "DOCS", "PERSONAL", "MONITORING" }
local WORKSPACE_ICON = {
  DEV = icons.WORKSPACE_DEV,
  WEB = icons.WORKSPACE_WEB,
  COMM = icons.WORKSPACE_COMM,
  DOCS = icons.WORKSPACE_DOCS,
  PERSONAL = icons.WORKSPACE_PERSONAL,
  MONITORING = icons.WORKSPACE_MONITORING,
}

local M = {}

sbar.add("item", "logo", {
  position = "left",
  icon = {
    string = icons.APPLE,
    font = "JetBrainsMono Nerd Font:Bold:15.0",
    color = colors.WORKSPACE_FOCUSED,
  },
  background = { drawing = false },
  padding_left = 8,
  padding_right = 6,
})

M.toggle_item = sbar.add("item", "workspace_toggle", {
  position = "left",
  icon = {
    string = icons.WORKSPACE_EXPAND,
    color = colors.FG_DIM,
    padding_left = 6,
    padding_right = 6,
  },
  background = { drawing = false },
  padding_left = 2,
  padding_right = 2,
})

M.workspace_items = {}
for _, ws in ipairs(WORKSPACES) do
  M.workspace_items[ws] = sbar.add("item", "workspace_" .. ws, {
    position = "left",
    icon = {
      string = WORKSPACE_ICON[ws],
      color = colors.FG_DIM,
      padding_left = 8,
      padding_right = 8,
      background = {
        drawing = true,
        color = colors.BG_MUTED,
        corner_radius = 6,
        height = 24,
        border_color = colors.BORDER,
        border_width = 1,
      },
    },
    label = {
      font = "sketchybar-app-font:Regular:13.0",
      color = colors.FG,
      padding_left = 8,
      padding_right = 8,
      drawing = false,
      background = {
        drawing = false,
        color = colors.WORKSPACE_APPS_BG,
        corner_radius = 6,
        height = 24,
      },
    },
    background = { drawing = false },
    padding_left = 3,
    padding_right = 3,
  })
end

local workspace_click = require("plugins.workspace_click")
workspace_click.register(M.workspace_items)

local workspace_toggle = require("plugins.workspace_toggle")
workspace_toggle.register(M.workspace_items, M.toggle_item)

return M
