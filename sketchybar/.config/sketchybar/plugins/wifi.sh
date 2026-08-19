#!/bin/bash
export PATH="/opt/homebrew/bin:$PATH"  # launchd não herda o PATH do login shell — sketchybar fica fora do PATH mínimo (/usr/bin:/bin:/usr/sbin:/sbin)
source "$HOME/.config/sketchybar/colors.sh"
source "$HOME/.config/sketchybar/icons.sh"

# Try getting Wi-Fi interface
WIFI_IFACE=$(networksetup -listallhardwareports 2>/dev/null | awk '/Wi-Fi/{getline; print $2}')
[ -z "$WIFI_IFACE" ] && WIFI_IFACE="en0"

# networksetup -getairportnetwork requires Location Services permission for the
# calling process and otherwise always reports "not associated", even when
# connected. ipconfig getsummary reads link status/SSID without that restriction.
SUMMARY=$(ipconfig getsummary "$WIFI_IFACE" 2>/dev/null)
LINK_ACTIVE=$(echo "$SUMMARY" | awk -F' : ' '/LinkStatusActive/{print $2}')
SSID=$(echo "$SUMMARY" | awk -F' : ' '/ SSID /{print $2}')

# Some environments intercept SSID lookups and return a masked placeholder
# (e.g. "<redacted>") instead of the real network name or an empty value.
# Never trust it blindly — only show it if it looks like an actual SSID.
case "$SSID" in
  *'<'*|*'>'*) SSID="" ;;
esac

if [ "$LINK_ACTIVE" != "TRUE" ]; then
  sketchybar --set wifi \
    icon="$ICON_WIFI_OFF" \
    icon.color="$COLOR_RED" \
    label="Off" \
    label.color="$COLOR_FG_DIM"
elif [ -z "$SSID" ]; then
  sketchybar --set wifi \
    icon="$ICON_WIFI" \
    icon.color="$COLOR_ACCENT" \
    label="Wi-Fi" \
    label.color="$COLOR_FG"
else
  # Shorten long SSID
  if [ ${#SSID} -gt 14 ]; then
    SSID_LABEL="$(echo "$SSID" | cut -c 1-11)..."
  else
    SSID_LABEL="$SSID"
  fi

  sketchybar --set wifi \
    icon="$ICON_WIFI" \
    icon.color="$COLOR_ACCENT" \
    label="$SSID_LABEL" \
    label.color="$COLOR_FG"
fi
