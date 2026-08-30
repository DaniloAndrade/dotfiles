local colors = require("colors")
local icons = require("icons")

local M = {}

local function trim(s)
  return (s or ""):gsub("%s+$", "")
end

function M.apply(item, volume, muted)
  volume = tostring(volume or "")
  if not volume:match("^%d+$") then
    item:set({
      icon = { string = icons.VOLUME_MUTED, color = colors.FG_DIM },
      label = { string = "—", color = colors.FG_DIM },
    })
    return
  end

  local n = tonumber(volume)
  local icon, color
  if muted == "true" or n == 0 then
    icon, color = icons.VOLUME_MUTED, colors.RED
  elseif n > 66 then
    icon, color = icons.VOLUME_100, colors.ACCENT
  elseif n > 33 then
    icon, color = icons.VOLUME_66, colors.ACCENT
  elseif n > 10 then
    icon, color = icons.VOLUME_33, colors.ACCENT
  else
    icon, color = icons.VOLUME_10, colors.ACCENT
  end

  item:set({
    icon = { string = icon, color = color },
    label = { string = n .. "%", color = colors.FG },
  })
end

function M.sync(item)
  sbar.exec("osascript -e 'output volume of (get volume settings)' 2>/dev/null", function(vol_result)
    sbar.exec("osascript -e 'output muted of (get volume settings)' 2>/dev/null", function(muted_result)
      M.apply(item, trim(vol_result), trim(muted_result))
    end)
  end)
end

function M.register(item)
  item:subscribe("volume_change", function(env)
    sbar.exec("osascript -e 'output muted of (get volume settings)' 2>/dev/null", function(muted_result)
      M.apply(item, env.INFO, trim(muted_result))
    end)
  end)

  item:subscribe("mouse.clicked", function(_)
    sbar.exec(
      "osascript -e 'if output muted of (get volume settings) is not missing value then set volume output muted not (output muted of (get volume settings))' 2>/dev/null",
      function()
        M.sync(item)
      end
    )
  end)
end

return M
