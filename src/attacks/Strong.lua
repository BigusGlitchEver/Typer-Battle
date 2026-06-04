-- STRONG: double FORWARD tap. Each completed phrase banks +1 charge and the
-- next phrase appears. ENTER fires for 20 + 10*charge (cap 120) then resets.
-- Switching modes WITHOUT firing drops the charge silently.
local class        = require 'lib.middleclass'
local TypingAttack = require 'src.attacks.TypingAttack'
local config       = require 'src.config'
local phrases      = require 'src.data.strongPhrases'
local popups       = require 'src.data.popups'

local random = love.math.random
local min    = math.min

local Strong = class('Strong', TypingAttack)

function Strong:initialize(game)
  TypingAttack.initialize(self, game, 'STRONG', 'STRONG >>', phrases)
  self.charge = 0
end

function Strong:enter()
  self.charge = 0
  TypingAttack.enter(self)
end

function Strong:exit()
  self.charge = 0                 -- leaving without ENTER loses the charge
  TypingAttack.exit(self)
end

function Strong:onComplete()
  self.charge = self.charge + 1
  self:serve()                    -- keep charging with the next phrase
end

function Strong:fire()
  local n = self.charge
  if n <= 0 then self.game:setMode('IDLE'); return end
  local dmg = min(config.STRONG_CAP, config.STRONG_BASE + config.STRONG_PER * n)
  self.game:damageDummy(dmg, popups.strong[random(#popups.strong)])
  self.charge = 0
  self.game:setMode('IDLE')
end

function Strong:hud()
  local n = self.charge
  local info = '(' .. n .. (n == 1 and ' phrase)' or ' phrases)')
  return 'CHARGE', min(1, n / config.STRONG_BARMAX), info
end

return Strong
