#!/bin/bash
source "$HOME/.config/sketchybar/colors.sh"

sketchybar --add item media center \
           --set media \
                 icon.font="JetBrainsMono Nerd Font:Bold:13.0" \
                 label.font="JetBrainsMono Nerd Font:Medium:12.0" \
                 label.color="$COLOR_FG" \
                 background.color="$COLOR_BG_CONTAINER" \
                 background.corner_radius=6 \
                 background.height=24 \
                 background.border_color="$COLOR_BORDER" \
                 background.border_width=1 \
                 background.drawing=on \
                 update_freq=5 \
                 script="$HOME/.config/sketchybar/plugins/media.sh" \
                 click_script="osascript -e 'tell application \"Spotify\" to playpause' && sketchybar --update"
