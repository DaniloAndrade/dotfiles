local colors = require("colors")
local icons = require("icons")

local M = {}

function M.apply(item, percent, charging)
  if not percent then
    return
  end

  local icon, color
  if charging then
    icon, color = icons.BATTERY_CHARGING, colors.GREEN
  elseif percent > 80 then
    icon, color = icons.BATTERY_100, colors.ACCENT
  elseif percent > 60 then
    icon, color = icons.BATTERY_75, colors.ACCENT
  elseif percent > 35 then
    icon, color = icons.BATTERY_50, colors.ACCENT
  elseif percent > 15 then
    icon, color = icons.BATTERY_25, colors.ACCENT
  else
    icon, color = icons.BATTERY_0, colors.RED
  end

  item:set({
    icon = { string = icon, color = color },
    label = { string = percent .. "%", color = colors.FG },
  })
end

function M.sync(item)
  sbar.exec("pmset -g batt", function(result)
    local info = result or ""
    local percent = tonumber(info:match("(%d+)%%"))
    local charging = info:find("AC Power", 1, true) ~= nil
    M.apply(item, percent, charging)
  end)
end

function M.register(item)
  item:set({ update_freq = 120 })
  item:subscribe({ "routine", "power_source_change", "system_woke" }, function(_)
    M.sync(item)
  end)
end

return M
