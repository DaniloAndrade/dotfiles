#!/usr/bin/env lua

package.cpath = package.cpath .. ";" .. os.getenv("HOME") .. "/.local/share/sketchybar_lua/?.so"
package.path = package.path .. ";" .. os.getenv("HOME") .. "/.config/sketchybar/lua/?.lua"

sbar = require("sketchybar")

-- Scratch smoke-test item — proves add/set/query round-trip through the
-- real running sketchybar daemon. Removed once Task 4 replaces this file's
-- body with the real workspace item wiring.
sbar.add("item", "__lua_smoke_test", {
  position = "left",
  icon = { string = "LUA-OK", font = "JetBrainsMono Nerd Font:Bold:13.0" },
  label = { drawing = false },
})

sbar.event_loop()
