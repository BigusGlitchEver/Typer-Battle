-- Love2D runs this before love.load to configure the window/modules.
local config = require 'src.config'

function love.conf(t)
  t.identity = 'typer-battle'
  t.window.title  = 'Typer-Battle'
  t.window.width  = config.WIN_W
  t.window.height = config.WIN_H
  t.window.resizable = false
  t.window.vsync = 1

  -- Trim modules we don't use (no sound yet, no physics).
  t.modules.physics  = false
  t.modules.joystick = false
end
