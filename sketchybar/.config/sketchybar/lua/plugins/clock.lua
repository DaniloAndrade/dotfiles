local colors = require("colors")
local icons = require("icons")

local M = {}

function M.apply(item)
  item:set({
    icon = { string = icons.CLOCK, color = colors.ACCENT },
    label = { string = os.date("%a %d %b  %H:%M"), color = colors.FG },
  })
end

M.sync = M.apply

function M.register(item)
  item:set({ update_freq = 30 })
  item:subscribe("routine", function(_)
    M.apply(item)
  end)
end

return M
