-- Base attack class. Every mode is an Attack subclass; the Game keeps one
-- instance of each and calls these lifecycle hooks. Defaults are no-ops so a
-- subclass only implements what it actually needs.
local class  = require 'lib.middleclass'
local config = require 'src.config'

local Attack = class('Attack')

function Attack:initialize(game, id, label)
  self.game  = game
  self.id    = id
  self.label = label
end

function Attack:enter() end           -- mode just became this
function Attack:exit() end            -- leaving this mode (cleanup)
function Attack:fire() end            -- ENTER pressed
function Attack:textinput(ch) end     -- a printable character typed
function Attack:backspace() end       -- BACKSPACE pressed
function Attack:click() end           -- mouse click (BOMB charging)
function Attack:update(dt, now) end   -- per-frame

-- HUD line for this mode: returns label, frac (0..1 bar or nil), info string.
function Attack:hud() return nil end

-- Typing prompt: returns text, index, wrong. nil text => no prompt.
function Attack:prompt() return nil end

-- Damage the player takes when the dummy lands a hit during this mode.
-- Only BLOCK overrides this to absorb.
function Attack:onDummyHit() return config.DUMMY_DAMAGE end

return Attack
