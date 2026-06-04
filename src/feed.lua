-- Combat feed: a small Discord-chat-style rolling log of recent actions.
-- Game pushes entries; the UI renders the last few. Each entry is
-- { actor, action, detail, kind }, where kind drives the detail color:
--   'you'   player dealt damage      (green)
--   'crit'  big player hit           (purple)
--   'enemy' player took damage       (red)
--   'block' player absorbed a hit    (muted)
local class = require 'lib.middleclass'

local CombatFeed = class('CombatFeed')

function CombatFeed:initialize(maxItems)
  self.max   = maxItems or 6
  self.items = {}
end

function CombatFeed:push(actor, action, detail, kind)
  self.items[#self.items + 1] = { actor = actor, action = action, detail = detail, kind = kind }
  while #self.items > self.max do
    table.remove(self.items, 1)
  end
end

return CombatFeed
