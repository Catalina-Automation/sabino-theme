-- Sabino Night for Rex, by Catalina Automation. GPL-3.0-or-later.
-- https://usecatalina.ai/sabino
--
-- Run once per Rex server start:  rex do --all rex/sabino-night.lua
-- It colors every open terminal, then each new one as it is created.

local theme = {
  scheme = "dark",
  background = "#14201A",
  foreground = "#F1EADB",
  cursor = "#D4A24C",
  palette = {
    "0=#1F3328",
    "1=#D88068",
    "2=#6B8772",
    "3=#D4A24C",
    "4=#93AAC0",
    "5=#C08F9B",
    "6=#7FAFA6",
    "7=#DCE3DA",
    "8=#436155",
    "9=#ECB6A2",
    "10=#B6C4B8",
    "11=#E8C988",
    "12=#C0CFDD",
    "13=#DCB4BC",
    "14=#A9CCC4",
    "15=#FBF6EC",
  },
}

local method = "com.superlogical.terminal.set_theme"

local function paint(session_id, block_id)
  if not session_id or not block_id then return end
  -- Blocks that are not terminals refuse the method; that is fine.
  rex.call(method, { session_id = session_id, block_id = block_id, args = theme })
end

local function paint_session(session_id)
  local result = rex.call("session.list_blocks", { session_id = session_id })
  if not result then return end
  for _, block in ipairs(result.blocks or {}) do
    paint(session_id, block.block_id or block.id)
  end
end

local sessions = rex.call("session.list")
if sessions then
  for _, session in ipairs(sessions.sessions or {}) do
    paint_session(session.session_id or session.id)
  end
end

rex.on("block_created", function(ctx, ev)
  paint(ctx.session_id or ev.session_id, ev.block_id)
end)
