#!/usr/bin/env lua

package.cpath = package.cpath .. ";" .. os.getenv("HOME") .. "/.local/share/sketchybar_lua/?.so"
package.path = package.path .. ";" .. os.getenv("HOME") .. "/.config/sketchybar/lua/?.lua"

sbar = require("sketchybar")

sbar.begin_config()
local spaces = require("items.spaces")
local aerospace_workspace = require("plugins.aerospace_workspace")
aerospace_workspace.register(spaces.workspace_items, spaces.toggle_item)
sbar.end_config()

-- Initial sync — mirrors the bash sketchybarrc's block 4, which primed
-- state from the actually-focused workspace at boot instead of waiting for
-- the first workspace-change event.
sbar.exec("aerospace list-workspaces --focused", function(result)
  local focused = (result or ""):gsub("%s+$", "")
  aerospace_workspace.apply(spaces.workspace_items, spaces.toggle_item, focused)
end)

sbar.event_loop()
