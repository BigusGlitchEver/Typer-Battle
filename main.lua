-- Typer-Battle -- entry point + top-level state machine.
--   SELECT  character select screen (no match running yet)
--   GAME    the match (existing game)
-- love callbacks delegate to modules so this file stays thin.
local Game          = require 'src.game'
local ui            = require 'src.ui'
local input         = require 'src.input'
local CharacterData = require 'src.characters.CharacterData'

local state = 'SELECT'          -- 'SELECT' | 'GAME'
local sel   = { index = 1 }     -- highlighted character on the select screen
local game                      -- created on confirm

function love.load()
  love.math.setRandomSeed(os.time())
  ui.load()
end

-- start a match with the currently highlighted character
local function startMatch()
  game  = Game(CharacterData.list[sel.index])   -- loads that character's pools
  state = 'GAME'
end

function love.update(dt)
  if state == 'GAME' then game:update(dt) end
end

function love.draw()
  if state == 'SELECT' then
    ui.drawSelect(sel.index, CharacterData.list)
  else
    ui.draw(game)
  end
end

function love.keypressed(key)
  if state == 'SELECT' then
    if input.selectKeypressed(sel, key, #CharacterData.list) then startMatch() end
    return
  end
  -- GAME: after a match ends, ENTER/SPACE returns to the select screen
  if not game.running and (key == 'return' or key == 'kpenter' or key == 'space') then
    state = 'SELECT'
    return
  end
  input.keypressed(game, key)
end

function love.textinput(text)
  if state == 'GAME' then input.textinput(game, text) end
end

function love.mousepressed(x, y, button)
  if state ~= 'GAME' then return end
  if not game.running then
    if button == 1 and ui.hitPlayAgain(x, y) then state = 'SELECT' end   -- rematch picker
  else
    input.mousepressed(game, x, y, button)
  end
end
