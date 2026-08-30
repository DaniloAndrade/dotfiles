local colors = require("colors")
local icons = require("icons")
local util = require("util")

local WORKSPACES = { "DEV", "WEB", "COMM", "DOCS", "PERSONAL", "MONITORING" }

local M = {}

function M.apply(workspace_items, toggle_item, focused)
  if focused == nil or focused == "" then
    sbar.exec("aerospace list-workspaces --focused", function(result)
      M.apply(workspace_items, toggle_item, util.trim(result))
    end)
    return
  end
  for _, ws in ipairs(WORKSPACES) do
    local item = workspace_items[ws]
    if ws == focused then
      item:set({
        icon = {
          color = colors.FG_DARK,
          background = {
            color = colors.WORKSPACE_FOCUSED,
            border_color = colors.BORDER_ACTIVE,
            border_width = 1,
          },
        },
        label = { drawing = false, background = { drawing = false } },
        drawing = true,
      })
    else
      item:set({
        icon = {
          color = colors.FG_DIM,
          background = {
            color = colors.BG_MUTED,
            border_color = colors.BORDER,
            border_width = 1,
          },
        },
        label = { drawing = false, background = { drawing = false } },
        drawing = false,
      })
    end
  end
  toggle_item:set({ icon = { string = icons.WORKSPACE_EXPAND } })
end

function M.register(workspace_items, toggle_item)
  sbar.add("event", "aerospace_workspace_change")
  -- Any single item can be the subscription anchor for a broadcast-style
  -- custom event; DEV is arbitrary. NOTE: if DEV is ever renamed/removed
  -- from WORKSPACES (here and in items/spaces.lua), this subscription
  -- silently stops firing — focus highlighting would freeze with no error.
  workspace_items.DEV:subscribe("aerospace_workspace_change", function(env)
    M.apply(workspace_items, toggle_item, env.FOCUSED_WORKSPACE)
  end)
end

return M
