#!/bin/bash
source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

MODE="${AEROSPACE_MODE:-$1}"

# Fallback: query aerospace if MODE is empty
if [ -z "$MODE" ]; then
  MODE="main"
fi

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
