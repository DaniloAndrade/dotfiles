#!/bin/bash
source "$HOME/.config/sketchybar/colors.sh"

sketchybar --add item wifi right \
           --set wifi \
                 icon.font="JetBrainsMono Nerd Font:Bold:13.0" \
                 label.font="JetBrainsMono Nerd Font:Medium:12.0" \
                 label.color="$COLOR_FG" \
                 background.color="$COLOR_BG_CONTAINER" \
                 background.corner_radius=6 \
                 background.height=24 \
                 background.border_color="$COLOR_BORDER" \
                 background.border_width=1 \
                 background.drawing=on \
                 padding_left=3 \
                 padding_right=3 \
                 update_freq=30 \
                 script="$HOME/.config/sketchybar/plugins/wifi.sh" \
           --subscribe wifi wifi_change
