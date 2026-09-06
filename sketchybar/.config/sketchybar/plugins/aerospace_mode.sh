#!/bin/bash
export PATH="/opt/homebrew/bin:$PATH"  # launchd não herda o PATH do login shell — sketchybar/aerospace ficam fora do PATH mínimo (/usr/bin:/bin:/usr/sbin:/sbin)

# on-mode-changed doesn't pass the new mode via env var or argument
# (unlike on-focus-changed/AEROSPACE_FOCUSED_WORKSPACE) — must query it.
# Apresentação (ícone/cor/label por modo) vive no companion Lua
# (lua/plugins/aerospace_mode.lua), que escuta este evento.
MODE="$(aerospace list-modes --current 2>/dev/null)"
[ -z "$MODE" ] && MODE="main"
sketchybar --trigger aerospace_mode_change MODE="$MODE"
