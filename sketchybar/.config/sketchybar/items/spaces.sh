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

# Toggle expandir/recolher a lista de workspaces (começa recolhido — só o
# workspace focado fica visível até o usuário clicar aqui).
sketchybar --add item workspace_toggle left \
           --set workspace_toggle \
                 icon="$ICON_WORKSPACE_EXPAND" \
                 icon.color="$COLOR_FG_DIM" \
                 icon.padding_left=6 \
                 icon.padding_right=6 \
                 background.drawing=off \
                 padding_left=2 \
                 padding_right=2 \
                 click_script="$HOME/.config/sketchybar/plugins/workspace_toggle.sh"

# Workspaces: DEV, WEB, COMM, DOCS, PERSONAL, MONITORING — ícone em vez de
# nome (bash 3.2 do macOS não tem array associativo, daí o case).
for ws in DEV WEB COMM DOCS PERSONAL MONITORING; do
  case "$ws" in
    DEV) icon="$ICON_WORKSPACE_DEV" ;;
    WEB) icon="$ICON_WORKSPACE_WEB" ;;
    COMM) icon="$ICON_WORKSPACE_COMM" ;;
    DOCS) icon="$ICON_WORKSPACE_DOCS" ;;
    PERSONAL) icon="$ICON_WORKSPACE_PERSONAL" ;;
    MONITORING) icon="$ICON_WORKSPACE_MONITORING" ;;
  esac

  sketchybar --add item "workspace_${ws}" left \
             --set "workspace_${ws}" \
                   icon="$icon" \
                   icon.color="$COLOR_FG_DIM" \
                   icon.padding_left=8 \
                   icon.padding_right=8 \
                   label.drawing=off \
                   background.color="$COLOR_BG_MUTED" \
                   background.corner_radius=6 \
                   background.height=24 \
                   background.border_color="$COLOR_BORDER" \
                   background.border_width=1 \
                   background.drawing=on \
                   padding_left=3 \
                   padding_right=3 \
                   click_script="$HOME/.config/sketchybar/plugins/workspace_click.sh ${ws}"
done
