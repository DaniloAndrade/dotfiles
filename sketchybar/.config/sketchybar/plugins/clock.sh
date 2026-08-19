#!/bin/bash
export PATH="/opt/homebrew/bin:$PATH"  # launchd não herda o PATH do login shell — sketchybar fica fora do PATH mínimo (/usr/bin:/bin:/usr/sbin:/sbin)
source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

sketchybar --set clock \
  icon="$ICON_CLOCK" \
  icon.color="$COLOR_ACCENT" \
  label="$(date '+%a %d %b  %H:%M')" \
  label.color="$COLOR_FG"
