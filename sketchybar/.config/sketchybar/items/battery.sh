#!/bin/bash
source "$HOME/.config/sketchybar/colors.sh"

sketchybar --add item battery right \
           --set battery \
                 icon.font="JetBrainsMono Nerd Font:Bold:13.0" \
                 label.font="JetBrainsMono Nerd Font:Bold:12.0" \
                 label.color="$COLOR_FG" \
                 background.color="$COLOR_BG_CONTAINER" \
                 background.corner_radius=6 \
                 background.height=24 \
                 background.border_color="$COLOR_BORDER" \
                 background.border_width=1 \
                 background.drawing=on \
                 padding_left=3 \
                 padding_right=3 \
                 update_freq=120 \
                 script="$HOME/.config/sketchybar/plugins/battery.sh" \
           --subscribe battery power_source_change system_woke
