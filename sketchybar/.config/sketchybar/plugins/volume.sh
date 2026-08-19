#!/bin/bash
export PATH="/opt/homebrew/bin:$PATH"  # launchd não herda o PATH do login shell — sketchybar fica fora do PATH mínimo (/usr/bin:/bin:/usr/sbin:/sbin)
source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

if [ "$SENDER" = "volume_change" ]; then
  VOLUME="$INFO"
  MUTED="$(osascript -e "output muted of (get volume settings)" 2>/dev/null)"
else
  VOLUME="$(osascript -e "output volume of (get volume settings)" 2>/dev/null)"
  MUTED="$(osascript -e "output muted of (get volume settings)" 2>/dev/null)"
fi

if [ "$MUTED" = "true" ] || [ "$VOLUME" -eq 0 ]; then
  ICON="$ICON_VOLUME_MUTED"
  COLOR="$COLOR_RED"
elif [ "$VOLUME" -gt 66 ]; then
  ICON="$ICON_VOLUME_100"
  COLOR="$COLOR_ACCENT"
elif [ "$VOLUME" -gt 33 ]; then
  ICON="$ICON_VOLUME_66"
  COLOR="$COLOR_ACCENT"
elif [ "$VOLUME" -gt 10 ]; then
  ICON="$ICON_VOLUME_33"
  COLOR="$COLOR_ACCENT"
else
  ICON="$ICON_VOLUME_10"
  COLOR="$COLOR_ACCENT"
fi

sketchybar --set volume \
  icon="$ICON" \
  icon.color="$COLOR" \
  label="${VOLUME}%" \
  label.color="$COLOR_FG"
