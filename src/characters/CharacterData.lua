-- Character registry. Lists all selectable fighters (loaded at startup) and
-- applies a chosen character's word/popup pools into the existing attack data
-- tables -- IN PLACE -- so the attack classes (Light/Strong/Block/Bomb) stay
-- completely pool-agnostic and untouched.
--
-- Pool mapping (this game has LIGHT / STRONG / BLOCK / BOMB; characters provide
-- light / medium / strong):
--     light.pool    -> LIGHT words        light.popups  -> LIGHT hit popups
--     strong.pool   -> STRONG phrases     strong.popups -> STRONG hit popups
--     medium.pool   -> BLOCK phrases      medium.popups -> BOMB explosion popups
local lightWords    = require 'src.data.lightWords'
local strongPhrases = require 'src.data.strongPhrases'
local blockPhrases  = require 'src.data.blockPhrases'
local popups        = require 'src.data.popups'

local M = {}

-- the four fighters, in select-screen order
M.list = {
  require 'src.characters.cookie_monster',
  require 'src.characters.professor_snooze',
  require 'src.characters.karen',
  require 'src.characters.gerald',
}

-- replace the contents of table `t` with the contents of `src` (keeps the same
-- table reference the attack classes already captured)
local function refill(t, src)
  for i = #t, 1, -1 do t[i] = nil end
  for i = 1, #src do t[i] = src[i] end
end

-- Load a character's pools into the live attack-data tables.
function M.apply(char)
  local m = char.moves
  refill(lightWords,    m.light.pool)
  refill(strongPhrases, m.strong.pool)
  refill(blockPhrases,  m.medium.pool)
  refill(popups.light,  m.light.popups)
  refill(popups.strong, m.strong.popups)
  refill(popups.bomb,   m.medium.popups)
end

return M
