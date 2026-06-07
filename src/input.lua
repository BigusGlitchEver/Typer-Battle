-- Input: maps Love2D events onto the Game. Typing comes through love.textinput
-- (printable chars); control keys come through love.keypressed. Arrow taps are
-- read as side-relative directions and turned into mode combos.
local config = require 'src.config'
local ui     = require 'src.ui'

local getTime = love.timer.getTime

local input = {}

-- physical arrow -> side-relative direction
local function dirFromKey(key, side)
  if key == 'up'   then return 'UP'   end
  if key == 'down' then return 'DOWN' end
  if side == 'LEFT' then
    if key == 'right' then return 'FORWARD' end
    if key == 'left'  then return 'BACK'    end
  else
    if key == 'left'  then return 'FORWARD' end
    if key == 'right' then return 'BACK'    end
  end
  return nil
end

-- FORWARD is "eager": one tap arms LIGHT immediately; a second tap within the
-- combo window upgrades to STRONG. BACK/DOWN only act on the double.
local function onDir(game, dir)
  local now = getTime()
  local isDouble = (dir == game.lastDir) and (now - game.lastTime <= config.COMBO_WINDOW)
  game.lastDir  = dir
  game.lastTime = now

  if dir == 'FORWARD' then
    game:setMode(isDouble and 'STRONG' or 'LIGHT')
  elseif dir == 'BACK' then
    if isDouble then game:setMode('BLOCK')
    else game.player.x = game.player.x - 1 end          -- single back = move flag
  elseif dir == 'DOWN' then
    if isDouble then game:setMode('BOMB') end           -- single down = nothing yet
  elseif dir == 'UP' then
    game.player:jump(now)                                -- jump = state flag
  end
end

-- SELECT screen: left/right cycle (wrap), Enter/Space confirm. Mutates
-- `sel.index` in place; returns true when the player confirms a fighter.
function input.selectKeypressed(sel, key, count)
  if key == 'escape' then love.event.quit(); return false end
  if key == 'left' then
    sel.index = (sel.index - 2) % count + 1
  elseif key == 'right' then
    sel.index = sel.index % count + 1
  elseif key == 'return' or key == 'kpenter' or key == 'space' then
    return true
  end
  return false
end

function input.keypressed(game, key)
  if not game.running then                               -- end screen
    if key == 'return' or key == 'kpenter' or key == 'space' then game:reset() end
    if key == 'escape' then love.event.quit() end
    return
  end

  if key == 'escape' then love.event.quit(); return end

  local dir = dirFromKey(key, game.player.side)
  if dir then onDir(game, dir); return end

  local atk = game:current()
  if key == 'return' or key == 'kpenter' then
    atk:fire()
  elseif key == 'backspace' then
    atk:backspace()
  end
end

function input.textinput(game, text)
  if not game.running then return end
  game:current():textinput(text:lower())                -- pools are lowercase
end

function input.mousepressed(game, x, y, button)
  if button ~= 1 then return end
  if not game.running then
    if ui.hitPlayAgain(x, y) then game:reset() end
  else
    game:current():click()                               -- BOMB charging
  end
end

return input
