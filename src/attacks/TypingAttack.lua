-- Shared behavior for attacks that involve typing a served word/phrase:
-- correct/wrong character handling, backspace, completion. LIGHT, STRONG and
-- BLOCK extend this; they supply a word pool and override onComplete().
local class  = require 'lib.middleclass'
local Attack = require 'src.attacks.Attack'

local random = love.math.random

local TypingAttack = class('TypingAttack', Attack)

function TypingAttack:initialize(game, id, label, pool)
  Attack.initialize(self, game, id, label)
  self.pool  = pool
  self.text  = ''
  self.index = 0       -- count of correctly typed characters
  self.wrong = false   -- last keypress was wrong (flash red, no advance)
end

function TypingAttack:enter() self:serve() end
function TypingAttack:exit()  self:clearTyping() end

function TypingAttack:clearTyping()
  self.text, self.index, self.wrong = '', 0, false
end

-- Put the next word/phrase on screen.
function TypingAttack:serve()
  self.text  = self.pool[random(#self.pool)]
  self.index = 0
  self.wrong = false
end

function TypingAttack:textinput(ch)
  local len = #self.text
  if self.index >= len then return end          -- already complete
  local correct = ch == self.text:sub(self.index + 1, self.index + 1)
  self.game.stats:recordKey(correct, self.game:now())
  if correct then
    self.index = self.index + 1
    self.wrong = false
    if self.index == len then
      self.game.stats:completeWord()
      self:onComplete()
    end
  else
    self.wrong = true                            -- do NOT advance
  end
end

function TypingAttack:backspace()
  if self.index > 0 then self.index = self.index - 1 end
  self.wrong = false
end

-- Default: finishing a word does nothing special (LIGHT waits for ENTER).
function TypingAttack:onComplete() end

function TypingAttack:prompt()
  return self.text, self.index, self.wrong
end

return TypingAttack
