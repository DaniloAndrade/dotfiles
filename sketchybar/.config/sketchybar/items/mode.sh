#!/bin/bash
source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

sketchybar --add item aerospace_mode left \
           --set aerospace_mode \
                 icon="$ICON_MODE_MAIN" \
                 icon.font="JetBrainsMono Nerd Font:Bold:12.0" \
                 icon.color="$COLOR_ACCENT" \
                 label="MAIN" \
                 label.font="JetBrainsMono Nerd Font:Bold:11.5" \
                 label.color="$COLOR_FG" \
                 background.color="$COLOR_BG_CONTAINER" \
                 background.corner_radius=6 \
                 background.height=24 \
                 background.border_color="$COLOR_BORDER" \
                 background.border_width=1 \
                 background.drawing=on \
                 padding_left=8 \
                 padding_right=4 \
                 popup.background.color="$COLOR_BG" \
                 popup.background.corner_radius=8 \
                 popup.background.border_color="$COLOR_BORDER_ACTIVE" \
                 popup.background.border_width=1 \
                 popup.height=30
