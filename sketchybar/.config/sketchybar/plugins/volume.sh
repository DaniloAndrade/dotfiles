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

# O dispositivo de saída padrão às vezes não expõe volume/mute controlável via
# CoreAudio (ex.: alto-falantes de monitor externo por DisplayPort/HDMI, sem
# fone conectado) — osascript retorna "missing value" pros dois nesse caso.
# Mesmo tratamento do wifi.sh: nunca jogar o placeholder cru na UI.
if ! [[ "$VOLUME" =~ ^[0-9]+$ ]]; then
  sketchybar --set volume \
    icon="$ICON_VOLUME_MUTED" \
    icon.color="$COLOR_FG_DIM" \
    label="—" \
    label.color="$COLOR_FG_DIM"
  exit 0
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
