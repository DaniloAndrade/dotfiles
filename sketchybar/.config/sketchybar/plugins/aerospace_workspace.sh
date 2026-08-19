#!/bin/bash
export PATH="/opt/homebrew/bin:$PATH"  # launchd não herda o PATH do login shell — sketchybar/aerospace ficam fora do PATH mínimo (/usr/bin:/bin:/usr/sbin:/sbin)
source "$HOME/.config/sketchybar/colors.sh"

# Triggered on workspace change (via aerospace.toml or sketchybar event)
FOCUSED="${AEROSPACE_FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused 2>/dev/null)}"

for ws in DEV WEB COMM DOCS PERSONAL MONITORING; do
  if [ "$ws" = "$FOCUSED" ]; then
    sketchybar --set "workspace_${ws}" \
      background.color="$COLOR_WORKSPACE_FOCUSED" \
      background.border_color="$COLOR_BORDER_ACTIVE" \
      background.border_width=1 \
      label.color="$COLOR_FG_DARK"
  else
    sketchybar --set "workspace_${ws}" \
      background.color="$COLOR_BG_MUTED" \
      background.border_color="$COLOR_BORDER" \
      background.border_width=1 \
      label.color="$COLOR_FG_DIM"
  fi
done
