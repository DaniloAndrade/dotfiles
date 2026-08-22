#!/bin/bash
source "$HOME/.config/sketchybar/colors.sh"

sketchybar --add item volume right \
           --set volume \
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
                 script="$HOME/.config/sketchybar/plugins/volume.sh" \
                 click_script="osascript -e 'if output muted of (get volume settings) is not missing value then set volume output muted not (output muted of (get volume settings))' && sketchybar --set volume script=\"$HOME/.config/sketchybar/plugins/volume.sh\"" \
           --subscribe volume volume_change
