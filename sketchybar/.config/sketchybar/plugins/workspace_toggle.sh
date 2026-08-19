#!/bin/bash
export PATH="/opt/homebrew/bin:$PATH"  # launchd não herda o PATH do login shell — sketchybar/aerospace ficam fora do PATH mínimo (/usr/bin:/bin:/usr/sbin:/sbin)
source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

CURRENT_ICON="$(sketchybar --query workspace_toggle | jq -r '.icon.value')"

if [ "$CURRENT_ICON" = "$ICON_WORKSPACE_COLLAPSE" ]; then
  # estava expandido -> recolhe, mostra só o workspace focado
  FOCUSED="$(aerospace list-workspaces --focused 2>/dev/null)"
  for ws in DEV WEB COMM DOCS PERSONAL MONITORING; do
    if [ "$ws" = "$FOCUSED" ]; then
      sketchybar --set "workspace_${ws}" drawing=on
    else
      sketchybar --set "workspace_${ws}" drawing=off
    fi
  done
  sketchybar --set workspace_toggle icon="$ICON_WORKSPACE_EXPAND"
else
  # estava recolhido -> expande, mostra os 6
  for ws in DEV WEB COMM DOCS PERSONAL MONITORING; do
    sketchybar --set "workspace_${ws}" drawing=on
  done
  sketchybar --set workspace_toggle icon="$ICON_WORKSPACE_COLLAPSE"
fi
