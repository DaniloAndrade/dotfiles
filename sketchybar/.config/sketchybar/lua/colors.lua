-- Ported from ../colors.sh — keep both in sync until every widget that reads
-- colors.sh has migrated (see the Lua migration spec, "Fora de escopo").
-- One intentional exception: WORKSPACE_APPS_BG below tracks a not-yet-
-- committed bash color value (see this migration's ledger) — colors.sh
-- doesn't have this key yet, colors.lua does, on purpose.
return {
  BAR = "0xb3011423",
  BG = "0xff011423",
  BG_CONTAINER = "0x66033259",
  BG_HOVER = "0x99033259",
  BG_MUTED = "0x33214969",
  BORDER = "0x40214969",
  BORDER_ACTIVE = "0x800FC5ED",
  SEPARATOR = "0x33214969",
  FG = "0xffCBE0F0",
  FG_DIM = "0xff5C83A5",
  FG_DARK = "0xff011423",
  WORKSPACE_FOCUSED = "0xff0FC5ED",
  WORKSPACE_APPS_BG = "0x590FC5ED",
  ACCENT = "0xff0FC5ED",
  CYAN = "0xff24EAF7",
  MODE_WINDOW = "0xff47FF9C",
  MODE_RESIZE = "0xffFFE073",
  MODE_SERVICE = "0xffA277FF",
  RED = "0xffE52E2E",
  GREEN = "0xff47FF9C",
}
