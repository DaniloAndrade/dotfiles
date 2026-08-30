#!/usr/bin/env lua

package.cpath = package.cpath .. ";" .. os.getenv("HOME") .. "/.local/share/sketchybar_lua/?.so"
package.path = package.path .. ";" .. os.getenv("HOME") .. "/.config/sketchybar/lua/?.lua"

sbar = require("sketchybar")
local util = require("util")

sbar.begin_config()
local spaces = require("items.spaces")
local aerospace_workspace = require("plugins.aerospace_workspace")
aerospace_workspace.register(spaces.workspace_items, spaces.toggle_item)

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

-- Before this migration, bash's items/spaces.sh was the first left-region
-- source, so the actual left-to-right order was
-- [logo][workspace_toggle][workspace_DEV..MONITORING][aerospace_mode][front_app].
-- The Lua companion now spawns after sketchybarrc's other bash-created items,
-- so its items get appended at the end of the bar instead. Reorder on every
-- (re)start to restore that layout — fire-and-forget, no callback needed.
sbar.exec("sketchybar --move aerospace_mode after workspace_MONITORING --move front_app after aerospace_mode")

-- Initial sync — mirrors the bash sketchybarrc's block 4, which primed
-- state from the actually-focused workspace at boot instead of waiting for
-- the first workspace-change event.
sbar.exec("aerospace list-workspaces --focused", function(result)
  local focused = util.trim(result)
  aerospace_workspace.apply(spaces.workspace_items, spaces.toggle_item, focused)
end)
front_app_plugin.sync(front_app.item)
volume_plugin.sync(volume.item)
wifi_plugin.sync(wifi.item)
battery_plugin.sync(battery.item)
clock_plugin.sync(clock.item)
media_plugin.sync(media.item)

sbar.event_loop()
