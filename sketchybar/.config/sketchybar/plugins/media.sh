#!/bin/bash
export PATH="/opt/homebrew/bin:$PATH"  # launchd não herda o PATH do login shell — sketchybar fica fora do PATH mínimo (/usr/bin:/bin:/usr/sbin:/sbin)
source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

STATE="$(osascript -e 'if application "Spotify" is running then tell application "Spotify" to get player state as string' 2>/dev/null)"

if [ "$STATE" = "playing" ]; then
  TRACK="$(osascript -e 'tell application "Spotify" to get name of current track' 2>/dev/null)"
  ARTIST="$(osascript -e 'tell application "Spotify" to get artist of current track' 2>/dev/null)"
  
  MEDIA_TEXT="$TRACK - $ARTIST"
  if [ ${#MEDIA_TEXT} -gt 30 ]; then
    MEDIA_TEXT="$(echo "$MEDIA_TEXT" | cut -c 1-27)..."
  fi

  sketchybar --set media \
    drawing=on \
    icon="$ICON_MEDIA" \
    icon.color="$COLOR_GREEN" \
    label="$MEDIA_TEXT" \
    label.color="$COLOR_FG"
else
  sketchybar --set media drawing=off
fi
