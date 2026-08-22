local icons = require("icons")

local M = {}

local function trim(s)
  return (s or ""):gsub("%s+$", "")
end

function M.register(workspace_items, toggle_item)
  toggle_item:subscribe("mouse.clicked", function(_)
    local state = toggle_item:query()
    if state.icon.value == icons.WORKSPACE_COLLAPSE then
      -- estava expandido -> recolhe, mostra só o focado
      sbar.exec("aerospace list-workspaces --focused", function(focused_result)
        local focused = trim(focused_result)
        for ws, item in pairs(workspace_items) do
          item:set({ drawing = (ws == focused) })
        end
        toggle_item:set({ icon = { string = icons.WORKSPACE_EXPAND } })
      end)
    else
      -- estava recolhido -> expande, mostra os 6
      for _, item in pairs(workspace_items) do
        item:set({ drawing = true })
      end
      toggle_item:set({ icon = { string = icons.WORKSPACE_COLLAPSE } })
    end
  end)
end

return M
