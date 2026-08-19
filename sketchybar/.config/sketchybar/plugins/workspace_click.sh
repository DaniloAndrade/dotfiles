#!/bin/bash
export PATH="/opt/homebrew/bin:$PATH"  # launchd não herda o PATH do login shell — sketchybar/aerospace ficam fora do PATH mínimo (/usr/bin:/bin:/usr/sbin:/sbin)
source "$HOME/.config/sketchybar/plugins/icon_map.sh"

WS="$1"
FOCUSED="$(aerospace list-workspaces --focused 2>/dev/null)"

if [ "$WS" != "$FOCUSED" ]; then
  aerospace workspace "$WS"
  exit 0
fi

CURRENT_DRAWING="$(sketchybar --query "workspace_${WS}" | jq -r '.label.drawing')"

if [ "$CURRENT_DRAWING" = "on" ]; then
  sketchybar --set "workspace_${WS}" label.drawing=off
  exit 0
fi

SEEN=""
ICONS=""
while IFS= read -r app; do
  [ -z "$app" ] && continue
  __icon_map "$app"
  case " $SEEN " in
    *" $icon_result "*) continue ;;
  esac
  SEEN="$SEEN $icon_result"
  ICONS="${ICONS}${icon_result} "
done < <(aerospace list-windows --workspace "$WS" --format '%{app-name}' 2>/dev/null)

[ -z "$ICONS" ] && exit 0

sketchybar --set "workspace_${WS}" \
  label="${ICONS% }" \
  label.font="sketchybar-app-font:Regular:16.0" \
  label.drawing=on
