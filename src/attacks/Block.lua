-- BLOCK: double BACK tap. Each completed phrase adds +1 shield (max 20).
-- Dummy hits drain shield by 3 instead of HP; reaching 0 shatters the block
-- (full damage + back to IDLE). Switching modes drops the shield.
local class        = require 'lib.middleclass'
local TypingAttack = require 'src.attacks.TypingAttack'
local config       = require 'src.config'
local phrases      = require 'src.data.blockPhrases'

local min = math.min

local Block = class('Block', TypingAttack)

function Block:initialize(game)
  TypingAttack.initialize(self, game, 'BLOCK', 'BLOCK <<', phrases)
  self.shield = 0
end

function Block:enter()
  self.shield = 0
  TypingAttack.enter(self)
end

function Block:exit()
  self.shield = 0
  TypingAttack.exit(self)
end

function Block:onComplete()
  self.shield = min(config.BLOCK_MAX, self.shield + 1)
  self:serve()
end

-- ENTER does nothing in BLOCK -- there is no attack to fire.
function Block:fire() end

function Block:onDummyHit()
  if self.shield <= 0 then
    return config.DUMMY_DAMAGE              -- nothing to absorb: full damage
  end
  self.shield = self.shield - config.BLOCK_DRAIN
  if self.shield <= 0 then
    self.shield = 0
    self.game:setMode('IDLE')              -- shatter
    return config.DUMMY_DAMAGE
  end
  return 0                                  -- absorbed, no HP lost
end

function Block:hud()
  return 'SHIELD', self.shield / config.BLOCK_MAX, '(' .. self.shield .. ')'
end

return Block
