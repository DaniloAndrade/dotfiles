local colors = require("colors")
local icons = require("icons")

local M = {}

local function trim(s)
  return (s or ""):gsub("%s+$", "")
end

function M.apply(item, state, track, artist)
  if state ~= "playing" then
    item:set({ drawing = false })
    return
  end

  local text = (track or "") .. " - " .. (artist or "")
  if #text > 30 then
    text = text:sub(1, 27) .. "..."
  end

  item:set({
    drawing = true,
    icon = { string = icons.MEDIA, color = colors.GREEN },
    label = { string = text, color = colors.FG },
  })
end

function M.sync(item)
  sbar.exec(
    "osascript -e 'if application \"Spotify\" is running then tell application \"Spotify\" to get player state as string' 2>/dev/null",
    function(state_result)
      local state = trim(state_result)
      if state ~= "playing" then
        M.apply(item, state)
        return
      end
      sbar.exec(
        "osascript -e 'tell application \"Spotify\" to get name of current track' 2>/dev/null",
        function(track_result)
          sbar.exec(
            "osascript -e 'tell application \"Spotify\" to get artist of current track' 2>/dev/null",
            function(artist_result)
              M.apply(item, state, trim(track_result), trim(artist_result))
            end
          )
        end
      )
    end
  )
end

function M.register(item)
  item:set({ update_freq = 5 })
  item:subscribe("routine", function(_)
    M.sync(item)
  end)
  item:subscribe("mouse.clicked", function(_)
    sbar.exec("osascript -e 'tell application \"Spotify\" to playpause' 2>/dev/null", function()
      M.sync(item)
    end)
  end)
end

return M
