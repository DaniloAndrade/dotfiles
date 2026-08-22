#!/usr/bin/env python3
"""Regenerate lua/plugins/icon_map.lua from plugins/icon_map.sh.

Run from the sketchybar/.config/sketchybar directory:
    python3 ../../tools/gen_icon_map.py
"""
import re
from pathlib import Path

SRC = Path("plugins/icon_map.sh")
DEST = Path("lua/plugins/icon_map.lua")

content = SRC.read_text()
start = content.index("### START-OF-ICON-MAP")
end = content.index("### END-OF-ICON-MAP")
body = content[start:end]

block_re = re.compile(
    r'^\s*((?:"(?:[^"\\]|\\.)*"\*?\s*\|?\s*)+)\)\s*\n\s*icon_result="(:[^"]*:)"\s*\n\s*;;',
    re.MULTILINE,
)
alt_re = re.compile(r'"((?:[^"\\]|\\.)*)"(\*)?')

exact = {}     # name -> icon, first case-block wins (matches bash top-to-bottom)
prefixes = []  # [(prefix, icon), ...] in file order

for m in block_re.finditer(body):
    blob, icon = m.groups()
    for name, is_prefix in alt_re.findall(blob):
        unescaped = name.replace('\\"', '"').replace("\\\\", "\\")
        if is_prefix:
            prefixes.append((unescaped, icon))
        elif unescaped not in exact:
            exact[unescaped] = icon

def lua_str(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'

lines = [
    "-- Generated from ../plugins/icon_map.sh by tools/gen_icon_map.py — do not hand-edit.",
    "-- Regenerate after updating icon_map.sh from upstream (kvndrsslr/sketchybar-app-font).",
    "",
    "local exact = {",
]
for name, icon in exact.items():
    lines.append(f"  [{lua_str(name)}] = {lua_str(icon)},")
lines += ["}", "", "local prefixes = {"]
for prefix, icon in prefixes:
    lines.append(f"  {{ prefix = {lua_str(prefix)}, icon = {lua_str(icon)} }},")
lines += ["}", "", "local M = {}", "", "function M.lookup(app_name)",
          "  local hit = exact[app_name]", "  if hit then return hit end",
          "  for _, entry in ipairs(prefixes) do",
          "    if app_name:sub(1, #entry.prefix) == entry.prefix then",
          "      return entry.icon", "    end", "  end",
          '  return ":default:"', "end", "", "return M", ""]

DEST.parent.mkdir(parents=True, exist_ok=True)
DEST.write_text("\n".join(lines))
print(f"{len(exact)} exact entries, {len(prefixes)} prefix entries -> {DEST}")
