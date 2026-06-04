-- The opponent entity: KING SLOTH, a giant radioactive sloth awake since 1987
-- and furious about it. Owns HP, face state, and its own 4-7s attack timer; it
-- asks the Game to resolve each hit so the BLOCK-vs-HP logic stays in one place.
local class  = require 'lib.middleclass'
local config = require 'src.config'

local random = love.math.random

-- Lazier/meaner ASCII faces (kept ASCII so the default font renders them).
local FACES = {
  idle = '(-_-#)',   -- asleep on its feet, still mad
  hurt = '(>_<#)',   -- that actually woke it up
  dead = '(x_x)',    -- back to sleep, permanently
}

local Dummy = class('Dummy')

function Dummy:initialize(now)
  self.name         = 'KING SLOTH'
  self.maxHp        = config.MAX_HP
  self.hp           = config.MAX_HP
  self.face         = 'idle'       -- idle | hurt | dead
  self.hurtUntil    = 0
  self.nextAttackAt = now + self:randDelay()
end

function Dummy:faceArt()
  return FACES[self.face] or FACES.idle
end

function Dummy:randDelay()
  return config.DUMMY_MIN + random() * (config.DUMMY_MAX - config.DUMMY_MIN)
end

function Dummy:hit(n, now)
  self.hp = math.max(0, self.hp - n)
  if self.hp <= 0 then
    self.face = 'dead'
  else
    self.face      = 'hurt'
    self.hurtUntil = now + config.HURT_TIME
  end
end

function Dummy:isDead()
  return self.hp <= 0
end

function Dummy:update(now, game)
  -- settle back to its idle glare once the hurt timer elapses
  if self.face == 'hurt' and now >= self.hurtUntil and self.hp > 0 then
    self.face = 'idle'
  end
  -- attack on the random timer
  if not self:isDead() and now >= self.nextAttackAt then
    game:dummyAttacks(now)
    self.nextAttackAt = now + self:randDelay()
  end
end

return Dummy
