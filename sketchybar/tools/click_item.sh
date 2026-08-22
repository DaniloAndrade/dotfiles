#!/bin/bash
# Clicks a sketchybar item at its real, current on-screen center.
#
# The bar reflows on nearly every state change (focus switch, expand/collapse,
# drill-down open/close) — a bounding rect computed even a moment before the
# click can already be stale, causing the click to land on the wrong item (or
# nothing). This script re-queries the item's bounding_rects immediately
# before clicking, closing that race in a single step. This exact class of
# bug was independently rediscovered three times during the 2026-08-22
# bash->Lua workspace migration (Task 6, Task 7, and manual live verification
# afterward) before being worth a script — see that migration's ledger.
#
# Also prefer this over a synthetic `sketchybar --trigger mouse.clicked
# NAME=X ...`: that broadcasts to every item subscribed to mouse.clicked, not
# just X, which contaminates any test once more than one item shares the
# event.
set -euo pipefail

if [ -z "${1:-}" ]; then
  echo "usage: click_item.sh <item_name> [display_key]" >&2
  echo "  display_key defaults to display-1 — check other keys with:" >&2
  echo "  sketchybar --query <item_name> | python3 -m json.tool" >&2
  exit 1
fi

if ! command -v cliclick >/dev/null 2>&1; then
  echo "cliclick not found — brew install cliclick" >&2
  exit 1
fi

ITEM="$1"
DISPLAY_KEY="${2:-display-1}"

COORD="$(
  sketchybar --query "$ITEM" | ITEM="$ITEM" DISPLAY_KEY="$DISPLAY_KEY" python3 -c '
import json, os, sys

item = os.environ["ITEM"]
display_key = os.environ["DISPLAY_KEY"]
d = json.load(sys.stdin)
rects = d.get("bounding_rects", {})
if display_key not in rects:
    sys.exit(f"item {item!r} has no bounding_rects[{display_key!r}] — not currently drawn on that display")
r = rects[display_key]
x = int(r["origin"][0] + r["size"][0] / 2)
y = int(r["origin"][1] + r["size"][1] / 2)
print(f"{x},{y}")
'
)"

echo "clicking $ITEM at $COORD" >&2
cliclick c:"$COORD"
