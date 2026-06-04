-- BOMB: double DOWN tap. The one non-typed attack. Arming starts a 3s fuse;
-- mouse clicks add +1 power each (max 20). Detonation deals 5 + 3*power, then
-- a 6s cooldown. Trying to arm during cooldown bounces back to IDLE.
local class  = require 'lib.middleclass'
local Attack = require 'src.attacks.Attack'
local config = require 'src.config'
local popups = require 'src.data.popups'

local random = love.math.random
local min, max = math.min, math.max

local Bomb = class('Bomb', Attack)

function Bomb:initialize(game)
  Attack.initialize(self, game, 'BOMB', 'BOMB vv')
  self.armed         = false
  self.power         = 0
  self.armedAt       = 0
  self.cooldownUntil = 0
end

function Bomb:enter()
  local now = self.game:now()
  if now < self.cooldownUntil then
    self.game:setMode('IDLE')      -- still cooling down: can't arm
    return
  end
  self.armed   = true
  self.power   = 0
  self.armedAt = now
end

function Bomb:exit()
  self.armed = false
end

function Bomb:click()
  if self.armed then
    self.power = min(config.BOMB_MAX, self.power + 1)
  end
end

function Bomb:update(dt, now)
  if self.armed and (now - self.armedAt) >= config.BOMB_FUSE then
    self:detonate(now)
  end
end

function Bomb:detonate(now)
  local dmg = config.BOMB_BASE + config.BOMB_PER * self.power
  self.game:damageDummy(dmg, popups.bomb[random(#popups.bomb)])
  self.armed         = false
  self.cooldownUntil = now + config.BOMB_COOLDOWN
  self.game:setMode('IDLE')
end

function Bomb:hud()
  if not self.armed then return nil end
  local remain = max(0, config.BOMB_FUSE - (self.game:now() - self.armedAt))
  local info = ('CLICK!  %d/%d   fuse %.1fs'):format(self.power, config.BOMB_MAX, remain)
  return 'POWER', self.power / config.BOMB_MAX, info
end

return Bomb
