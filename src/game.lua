-- Game orchestrator: owns the player, dummy, the attack instances, the current
-- mode, and the win/lose state. Attacks and input talk to the world through
-- this small API (setMode / damageDummy / damagePlayer / now).
local class  = require 'lib.middleclass'
local config = require 'src.config'

local Player = require 'src.player'
local Dummy  = require 'src.dummy'
local Attack = require 'src.attacks.Attack'
local Light  = require 'src.attacks.Light'
local Strong = require 'src.attacks.Strong'
local Block  = require 'src.attacks.Block'
local Bomb   = require 'src.attacks.Bomb'
local Stats         = require 'src.stats'
local CombatFeed    = require 'src.feed'
local CharacterData = require 'src.characters.CharacterData'

local Game = class('Game')

-- A character is required: its word/popup pools are loaded into the attack
-- system here, and the table is kept so the UI can show its name + face.
function Game:initialize(character)
  self.character = character or CharacterData.list[1]
  CharacterData.apply(self.character)
  self:reset()
end

-- single clock source for the whole game (monotonic seconds)
function Game:now()
  return love.timer.getTime()
end

-- Full reset == Play Again. Fresh entities + fresh attack instances.
function Game:reset()
  local now = self:now()
  self.running = true
  self.result  = nil
  self.mode    = 'IDLE'
  self.player  = Player()
  self.dummy   = Dummy(now)
  self.stats   = Stats()
  self.feed    = CombatFeed(6)
  self.attacks = {
    IDLE   = Attack(self, 'IDLE', 'IDLE'),
    LIGHT  = Light(self),
    STRONG = Strong(self),
    BLOCK  = Block(self),
    BOMB   = Bomb(self),
  }
  self.popupText      = nil
  self.popupUntil     = 0
  self.dummyFlashUntil = 0
  self.lastDir  = nil          -- arrow-combo tracking
  self.lastTime = 0
end

function Game:current()
  return self.attacks[self.mode]
end

-- Idempotent: re-selecting the same mode is a no-op so stray extra arrow taps
-- can't silently wipe STRONG charge / BLOCK shield.
function Game:setMode(mode)
  if mode == self.mode then return end
  self.attacks[self.mode]:exit()
  self.mode = mode
  self.attacks[mode]:enter()
end

function Game:showPopup(text)
  self.popupText  = text
  self.popupUntil = self:now() + config.POPUP_TIME
end

function Game:damageDummy(dmg, popup)
  local before = self.dummy.hp
  self.dummy:hit(dmg, self:now())
  self.stats:addDealt(before - self.dummy.hp)
  self:showPopup(popup)
  self.feed:push('YOU', self.mode, '-' .. dmg, dmg >= 40 and 'crit' or 'you')
  if self.dummy:isDead() then self:endGame('win') end
end

function Game:damagePlayer(dmg)
  local before = self.player.hp
  self.player:damage(dmg)
  self.stats:addTaken(before - self.player.hp)
  if self.player:isDead() then self:endGame('lose') end
end

-- The dummy landed a hit: the current mode decides how much HP it costs.
function Game:dummyAttacks(now)
  self.dummyFlashUntil = now + config.POPUP_TIME
  local dmg = self:current():onDummyHit()
  if dmg > 0 then
    self:damagePlayer(dmg)
    self.feed:push('KING SLOTH', 'ATTACK', '-' .. dmg, 'enemy')
  else
    self.feed:push('KING SLOTH', 'ATTACK', 'BLOCKED', 'block')
  end
end

function Game:endGame(result)
  self.running = false
  self.result  = result
  self.stats:finish(self:now())
  if result == 'win' then self.dummy.face = 'dead' end
end

function Game:bombCooldownRemaining()
  return math.max(0, self.attacks.BOMB.cooldownUntil - self:now())
end

function Game:update(dt)
  if not self.running then return end
  local now = self:now()
  self:current():update(dt, now)
  self.dummy:update(now, self)
  self.player:update(now)
  if self.popupText and now >= self.popupUntil then
    self.popupText = nil
  end
end

return Game
