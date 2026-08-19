#!/bin/bash
export PATH="/opt/homebrew/bin:$PATH"  # launchd não herda o PATH do login shell — sketchybar/aerospace ficam fora do PATH mínimo (/usr/bin:/bin:/usr/sbin:/sbin)
source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

# Triggered on workspace change (via aerospace.toml or sketchybar event)
FOCUSED="${AEROSPACE_FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused 2>/dev/null)}"

for ws in DEV WEB COMM DOCS PERSONAL MONITORING; do
  if [ "$ws" = "$FOCUSED" ]; then
    sketchybar --set "workspace_${ws}" \
      background.color="$COLOR_WORKSPACE_FOCUSED" \
      background.border_color="$COLOR_BORDER_ACTIVE" \
      background.border_width=1 \
      icon.color="$COLOR_FG_DARK" \
      label.drawing=off \
      drawing=on
  else
    sketchybar --set "workspace_${ws}" \
      background.color="$COLOR_BG_MUTED" \
      background.border_color="$COLOR_BORDER" \
      background.border_width=1 \
      icon.color="$COLOR_FG_DIM" \
      label.drawing=off \
      drawing=off
  fi
done

# Toda troca de workspace recolhe a lista de volta (só o ativo fica visível)
sketchybar --set workspace_toggle icon="$ICON_WORKSPACE_EXPAND"
