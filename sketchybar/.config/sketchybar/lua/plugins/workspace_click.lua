local icon_map = require("plugins.icon_map")
local util = require("util")

local M = {}

function M.register(workspace_items)
  for ws, item in pairs(workspace_items) do
    item:subscribe("mouse.clicked", function(_)
      sbar.exec("aerospace list-workspaces --focused", function(focused_result)
        local focused = util.trim(focused_result)
        if ws ~= focused then
          sbar.exec("aerospace workspace " .. ws)
          return
        end

        local info = item:query()
        if info.label.drawing == "on" then
          item:set({ label = { drawing = false, background = { drawing = false } } })
          return
        end

        sbar.exec(
          "aerospace list-windows --workspace " .. ws .. " --format '%{app-name}'",
          function(windows_result)
            local seen = {}
            local icon_list = {}
            for app in util.trim(windows_result):gmatch("[^\r\n]+") do
              if app ~= "" then
                local icon = icon_map.lookup(app)
                if not seen[icon] then
                  seen[icon] = true
                  table.insert(icon_list, icon)
                end
              end
            end
            if #icon_list == 0 then return end
            item:set({
              label = {
                string = table.concat(icon_list, " "),
                drawing = true,
                background = { drawing = true },
                font = "sketchybar-app-font:Regular:12.0",
                y_offset = -1,
              },
            })
          end
        )
      end)
    end)
  end
end

return M
