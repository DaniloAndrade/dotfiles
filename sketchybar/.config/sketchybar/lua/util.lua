local M = {}

-- Strips trailing whitespace (osascript/aerospace CLI output routinely
-- carries a trailing newline). Wrapped in an extra pair of parens so only
-- the first value of gsub's (string, count) return escapes -- the bare
-- `return (s or ""):gsub(...)` this replaced across the tree let the
-- substitution count leak out as a second return value, a latent trap for
-- any call site that assigns the result into a table constructor.
function M.trim(s)
  return ((s or ""):gsub("%s+$", ""))
end

-- UTF-8 codepoint-aware truncation with ellipsis. Lua's `#`/`string.sub`
-- operate on raw bytes, unlike bash's `${#VAR}`/`cut -c` under a UTF-8
-- locale, which count characters -- a byte-based cut can slice a
-- multi-byte sequence in half (e.g. an accented letter in a track name or
-- SSID), producing a garbled/replacement glyph in the bar. Falls back to
-- the old byte-based behavior if `s` isn't valid UTF-8 (utf8.len returns
-- nil in that case) rather than erroring.
function M.truncate(s, max_len)
  s = s or ""
  local len = utf8.len(s)
  if len == nil then
    if #s > max_len then
      return s:sub(1, max_len - 3) .. "..."
    end
    return s
  end
  if len <= max_len then
    return s
  end
  local cut = utf8.offset(s, max_len - 3 + 1) - 1
  return s:sub(1, cut) .. "..."
end

return M
