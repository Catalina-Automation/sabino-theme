-- Sabino Day for Rex, by Catalina Automation. GPL-3.0-or-later.
-- https://usecatalina.ai/sabino
--
-- Run once per Rex server start:  rex do --all rex/sabino-day.lua
-- It colors every open terminal, then each new one as it is created.

local theme = {
  scheme = "light",
  background = "#FBF6EC",
  foreground = "#0F1612",
  cursor = "#B58235",
  palette = {
    "0=#28302B",
    "1=#A8492C",
    "2=#2F4A3A",
    "3=#8F6320",
    "4=#2F4459",
    "5=#7C4E5E",
    "6=#2F5A54",
    "7=#CFD2CC",
    "8=#5C645E",
    "9=#B85A3E",
    "10=#436155",
    "11=#B58235",
    "12=#4E6A87",
    "13=#9C6B7A",
    "14=#3D6B65",
    "15=#F0F0EA",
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
