local colors = require("colors")
local icons = require("icons")
local util = require("util")

local MODES = {
  main = {
    icon = icons.MODE_MAIN,
    icon_color = colors.ACCENT,
    label = "MAIN",
    label_color = colors.FG,
    bg = colors.BG_CONTAINER,
    border = colors.BORDER,
  },
  window = {
    icon = icons.MODE_WINDOW,
    icon_color = colors.FG_DARK,
    label = "WINDOW",
    label_color = colors.FG_DARK,
    bg = colors.MODE_WINDOW,
    border = colors.MODE_WINDOW,
  },
  resize = {
    icon = icons.MODE_RESIZE,
    icon_color = colors.FG_DARK,
    label = "RESIZE",
    label_color = colors.FG_DARK,
    bg = colors.MODE_RESIZE,
    border = colors.MODE_RESIZE,
  },
  service = {
    icon = icons.MODE_SERVICE,
    icon_color = colors.FG_DARK,
    label = "SERVICE",
    label_color = colors.FG_DARK,
    bg = colors.MODE_SERVICE,
    border = colors.MODE_SERVICE,
  },
}

local M = {}

function M.apply(item, mode)
  local m = MODES[mode] or MODES.main
  item:set({
    icon = { string = m.icon, color = m.icon_color },
    label = { string = m.label, color = m.label_color },
    background = { color = m.bg, border_color = m.border, border_width = 1 },
  })
end

function M.sync(item)
  sbar.exec("aerospace list-modes --current 2>/dev/null", function(result)
    local mode = util.trim(result)
    if mode == "" then
      mode = "main"
    end
    M.apply(item, mode)
  end)
end

function M.register(item)
  sbar.add("event", "aerospace_mode_change")
  item:subscribe("aerospace_mode_change", function(env)
    M.apply(item, env.MODE)
  end)
end

return M
