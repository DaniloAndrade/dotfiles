local colors = require("colors")

local M = {}

local function trim(s)
  return (s or ""):gsub("%s+$", "")
end

function M.apply(item, app)
  if app == nil or app == "" then
    item:set({ drawing = false })
  else
    item:set({
      drawing = true,
      label = { string = app, color = colors.FG },
    })
  end
end

function M.sync(item)
  sbar.exec(
    "osascript -e 'tell application \"System Events\" to get name of first application process whose frontmost is true' 2>/dev/null",
    function(result)
      M.apply(item, trim(result))
    end
  )
end

function M.register(item)
  item:subscribe("front_app_switched", function(env)
    M.apply(item, env.INFO)
  end)
end

return M
