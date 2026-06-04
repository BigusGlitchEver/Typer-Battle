-- Player entity. Position/side/jump are state flags only (no movement
-- animation this iteration), per spec. Player starts on the LEFT.
local class  = require 'lib.middleclass'
local config = require 'src.config'

local Player = class('Player')

function Player:initialize()
  self.maxHp     = config.MAX_HP
  self.hp        = config.MAX_HP
  self.side      = 'LEFT'        -- flip to 'RIGHT' later to mirror controls
  self.x         = 0            -- forward/back movement flag
  self.jumping   = false
  self.jumpUntil = 0
end

function Player:damage(n)
  self.hp = math.max(0, self.hp - n)
end

function Player:jump(now)
  self.jumping   = true
  self.jumpUntil = now + config.JUMP_TIME
end

function Player:update(now)
  if self.jumping and now >= self.jumpUntil then
    self.jumping = false
  end
end

function Player:isDead()
  return self.hp <= 0
end

return Player
