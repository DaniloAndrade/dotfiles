#!/bin/bash
source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

# Apple / Distro Logo
sketchybar --add item logo left \
           --set logo \
                 icon="$ICON_APPLE" \
                 icon.font="JetBrainsMono Nerd Font:Bold:15.0" \
                 icon.color="$COLOR_WORKSPACE_FOCUSED" \
                 background.drawing=off \
                 padding_left=8 \
                 padding_right=6

# Workspaces: DEV, WEB, COMM, DOCS, PERSONAL, MONITORING
for ws in DEV WEB COMM DOCS PERSONAL MONITORING; do
  sketchybar --add item "workspace_${ws}" left \
             --set "workspace_${ws}" \
                   label="$ws" \
                   label.font="JetBrainsMono Nerd Font:Bold:11.5" \
                   label.color="$COLOR_FG_DIM" \
                   background.color="$COLOR_BG_MUTED" \
                   background.corner_radius=6 \
                   background.height=24 \
                   background.border_color="$COLOR_BORDER" \
                   background.border_width=1 \
                   background.drawing=on \
                   padding_left=3 \
                   padding_right=3 \
                   click_script="aerospace workspace ${ws}"
done
