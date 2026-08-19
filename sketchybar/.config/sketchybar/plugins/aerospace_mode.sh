#!/bin/bash
export PATH="/opt/homebrew/bin:$PATH"  # launchd não herda o PATH do login shell — sketchybar/aerospace ficam fora do PATH mínimo (/usr/bin:/bin:/usr/sbin:/sbin)
source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

# on-mode-changed doesn't pass the new mode via env var or argument
# (unlike on-focus-changed/AEROSPACE_FOCUSED_WORKSPACE) — must query it.
MODE="$(aerospace list-modes --current 2>/dev/null)"
[ -z "$MODE" ] && MODE="main"

case "$MODE" in
  "window")
    sketchybar --set aerospace_mode \
      icon="$ICON_MODE_WINDOW" \
      icon.color="$COLOR_FG_DARK" \
      label="WINDOW" \
      label.color="$COLOR_FG_DARK" \
      background.color="$COLOR_MODE_WINDOW" \
      background.border_color="$COLOR_MODE_WINDOW" \
      background.border_width=1
    ;;
  "resize")
    sketchybar --set aerospace_mode \
      icon="$ICON_MODE_RESIZE" \
      icon.color="$COLOR_FG_DARK" \
      label="RESIZE" \
      label.color="$COLOR_FG_DARK" \
      background.color="$COLOR_MODE_RESIZE" \
      background.border_color="$COLOR_MODE_RESIZE" \
      background.border_width=1
    ;;
  "service")
    sketchybar --set aerospace_mode \
      icon="$ICON_MODE_SERVICE" \
      icon.color="$COLOR_FG_DARK" \
      label="SERVICE" \
      label.color="$COLOR_FG_DARK" \
      background.color="$COLOR_MODE_SERVICE" \
      background.border_color="$COLOR_MODE_SERVICE" \
      background.border_width=1
    ;;
  *)
    sketchybar --set aerospace_mode \
      icon="$ICON_MODE_MAIN" \
      icon.color="$COLOR_ACCENT" \
      label="MAIN" \
      label.color="$COLOR_FG" \
      background.color="$COLOR_BG_CONTAINER" \
      background.border_color="$COLOR_BORDER" \
      background.border_width=1
    ;;
esac
