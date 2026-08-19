#!/bin/bash
export PATH="/opt/homebrew/bin:$PATH"  # launchd não herda o PATH do login shell — sketchybar fica fora do PATH mínimo (/usr/bin:/bin:/usr/sbin:/sbin)
source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

BATT_INFO="$(pmset -g batt)"
PERCENT="$(echo "$BATT_INFO" | grep -Eo "\d+%" | cut -d% -f1)"
CHARGING="$(echo "$BATT_INFO" | grep -q "AC Power" && echo "true" || echo "false")"

[ -z "$PERCENT" ] && exit 0

ICON_COLOR="$COLOR_ACCENT"

if [ "$CHARGING" = "true" ]; then
  ICON="$ICON_BATTERY_CHARGING"
  ICON_COLOR="$COLOR_GREEN"
else
  if [ "$PERCENT" -gt 80 ]; then
    ICON="$ICON_BATTERY_100"
  elif [ "$PERCENT" -gt 60 ]; then
    ICON="$ICON_BATTERY_75"
  elif [ "$PERCENT" -gt 35 ]; then
    ICON="$ICON_BATTERY_50"
  elif [ "$PERCENT" -gt 15 ]; then
    ICON="$ICON_BATTERY_25"
  else
    ICON="$ICON_BATTERY_0"
    ICON_COLOR="$COLOR_RED"
  fi
fi

sketchybar --set battery \
  icon="$ICON" \
  icon.color="$ICON_COLOR" \
  label="${PERCENT}%" \
  label.color="$COLOR_FG"
