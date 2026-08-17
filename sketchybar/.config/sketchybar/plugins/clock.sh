#!/bin/bash
source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

sketchybar --set clock \
  icon="$ICON_CLOCK" \
  icon.color="$COLOR_ACCENT" \
  label="$(date '+%a %d %b  %H:%M')" \
  label.color="$COLOR_FG"
