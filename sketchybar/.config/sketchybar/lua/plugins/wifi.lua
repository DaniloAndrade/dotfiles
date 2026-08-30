local colors = require("colors")
local icons = require("icons")

local M = {}

function M.apply(item, link_active, ssid)
  ssid = ssid or ""
  if ssid:find("<", 1, true) or ssid:find(">", 1, true) then
    ssid = ""
  end

  if link_active ~= "TRUE" then
    item:set({
      icon = { string = icons.WIFI_OFF, color = colors.RED },
      label = { string = "Off", color = colors.FG_DIM },
    })
  elseif ssid == "" then
    item:set({
      icon = { string = icons.WIFI, color = colors.ACCENT },
      label = { string = "Wi-Fi", color = colors.FG },
    })
  else
    local label = ssid
    if #ssid > 14 then
      label = ssid:sub(1, 11) .. "..."
    end
    item:set({
      icon = { string = icons.WIFI, color = colors.ACCENT },
      label = { string = label, color = colors.FG },
    })
  end
end

local function wifi_interface(ports_result)
  local lines = {}
  for line in (ports_result or ""):gmatch("[^\r\n]+") do
    table.insert(lines, line)
  end
  for i, line in ipairs(lines) do
    if line:find("Wi%-Fi") and lines[i + 1] then
      local device = lines[i + 1]:match("%S+%s+(%S+)")
      if device then
        return device
      end
    end
  end
  return "en0"
end

function M.sync(item)
  sbar.exec("networksetup -listallhardwareports 2>/dev/null", function(ports_result)
    local iface = wifi_interface(ports_result)
    sbar.exec("ipconfig getsummary " .. iface .. " 2>/dev/null", function(summary_result)
      local link_active, ssid
      for line in (summary_result or ""):gmatch("[^\r\n]+") do
        local key, val = line:match("^%s*(.-)%s*:%s*(.-)%s*$")
        if key == "LinkStatusActive" then
          link_active = val
        elseif key == "SSID" then
          ssid = val
        end
      end
      M.apply(item, link_active, ssid)
    end)
  end)
end

function M.register(item)
  item:set({ update_freq = 30 })
  item:subscribe({ "routine", "wifi_change" }, function(_)
    M.sync(item)
  end)
end

return M
