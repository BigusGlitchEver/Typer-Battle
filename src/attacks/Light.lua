-- LIGHT: single FORWARD tap. Type a word, press ENTER to bonk for 8, repeat.
local class        = require 'lib.middleclass'
local TypingAttack = require 'src.attacks.TypingAttack'
local config       = require 'src.config'
local words        = require 'src.data.lightWords'
local popups       = require 'src.data.popups'

local random = love.math.random

local Light = class('Light', TypingAttack)

function Light:initialize(game)
  TypingAttack.initialize(self, game, 'LIGHT', 'LIGHT >', words)
end

-- Completing the word just leaves it ready; ENTER fires it.
function Light:onComplete() end

function Light:fire()
  if self.index < #self.text then return end          -- not finished yet
  self.game:damageDummy(config.LIGHT_DAMAGE, popups.light[random(#popups.light)])
  self:serve()                                          -- next word immediately
end

function Light:hud()
  return nil   -- no charge meter for light; the word box + tab convey the mode
end

return Light
