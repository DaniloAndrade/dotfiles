#!/usr/bin/env lua

package.cpath = package.cpath .. ";" .. os.getenv("HOME") .. "/.local/share/sketchybar_lua/?.so"
package.path = package.path .. ";" .. os.getenv("HOME") .. "/.config/sketchybar/lua/?.lua"

sbar = require("sketchybar")
local util = require("util")
local colors = require("colors")

-- 1. Global Bar Properties (Floating Island Acrylic) — ported from the bash
-- sketchybarrc's block 1 (`sketchybar --bar ...`).
sbar.bar({
  position = "top",
  height = 36,
  blur_radius = 25,
  color = colors.BAR,
  corner_radius = 11,
  margin = 10,
  y_offset = 6,
  padding_left = 6,
  padding_right = 6,
  border_color = colors.BORDER,
  border_width = 1,
  topmost = "window",
  sticky = true,
})

-- 2. Global Item Defaults (JetBrainsMono Nerd Font) — ported from block 2
-- (`sketchybar --default ...`). Applies to every item added below.
sbar.default({
  icon = {
    font = "JetBrainsMono Nerd Font:Bold:13.0",
    color = colors.ACCENT,
    padding_left = 6,
    padding_right = 6,
  },
  label = {
    font = "JetBrainsMono Nerd Font:Bold:12.0",
    color = colors.FG,
    padding_right = 6,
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

sbar.begin_config()
local spaces = require("items.spaces")
local aerospace_workspace = require("plugins.aerospace_workspace")
aerospace_workspace.register(spaces.workspace_items, spaces.toggle_item)

local mode = require("items.mode")
local mode_plugin = require("plugins.aerospace_mode")
mode_plugin.register(mode.item)

local front_app = require("items.front_app")
local front_app_plugin = require("plugins.front_app")
front_app_plugin.register(front_app.item)

local volume = require("items.volume")
local volume_plugin = require("plugins.volume")
volume_plugin.register(volume.item)

local wifi = require("items.wifi")
local wifi_plugin = require("plugins.wifi")
wifi_plugin.register(wifi.item)

local battery = require("items.battery")
local battery_plugin = require("plugins.battery")
battery_plugin.register(battery.item)

local clock = require("items.clock")
local clock_plugin = require("plugins.clock")
clock_plugin.register(clock.item)

local media = require("items.media")
local media_plugin = require("plugins.media")
media_plugin.register(media.item)
sbar.end_config()

-- Initial sync — mirrors the bash sketchybarrc's block 4, which primed
-- state from the actually-focused workspace at boot instead of waiting for
-- the first workspace-change event.
sbar.exec("aerospace list-workspaces --focused", function(result)
  local focused = util.trim(result)
  aerospace_workspace.apply(spaces.workspace_items, spaces.toggle_item, focused)
end)
mode_plugin.sync(mode.item)
front_app_plugin.sync(front_app.item)
volume_plugin.sync(volume.item)
wifi_plugin.sync(wifi.item)
battery_plugin.sync(battery.item)
clock_plugin.sync(clock.item)
media_plugin.sync(media.item)

sbar.event_loop()
