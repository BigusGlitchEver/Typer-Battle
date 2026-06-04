-- Typer-Battle -- entry point. Thin glue: every love callback delegates to a
-- module so this file stays tiny and the logic stays modular.
local Game  = require 'src.game'
local ui    = require 'src.ui'
local input = require 'src.input'

local game

function love.load()
  love.math.setRandomSeed(os.time())
  ui.load()
  game = Game()
end

function love.update(dt)
  game:update(dt)
end

function love.draw()
  ui.draw(game)
end

function love.keypressed(key)
  input.keypressed(game, key)
end

function love.textinput(text)
  input.textinput(game, text)
end

function love.mousepressed(x, y, button)
  input.mousepressed(game, x, y, button)
end
