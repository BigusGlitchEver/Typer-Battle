-- UI: every love.graphics call lives here. Reads Game state (passed in) and
-- draws it; never mutates state. Style: modern "Discord gaming app" -- dark
-- navy panels, purple/blurple accents, red enemy / green success, muted grays.
-- No yellow. The typing word box is the centerpiece.
local config = require 'src.config'

local lg      = love.graphics
local getTime = love.timer.getTime

local ui = {}

-- palette (hex -> 0..1)
local C = {
  bg      = { 0.059, 0.063, 0.094 },        -- #0F1018
  panel1  = { 0.094, 0.102, 0.153 },        -- #181A27
  panel2  = { 0.125, 0.137, 0.212 },        -- #202336
  purple  = { 0.545, 0.361, 0.965 },        -- #8B5CF6
  purple2 = { 0.659, 0.333, 0.969 },        -- #A855F7
  blue    = { 0.345, 0.396, 0.949 },        -- #5865F2
  red     = { 0.937, 0.267, 0.267 },        -- #EF4444
  green   = { 0.133, 0.773, 0.369 },        -- #22C55E
  white   = { 1.000, 1.000, 1.000 },
  text    = { 0.90, 0.91, 0.95 },
  muted   = { 0.60, 0.63, 0.70 },
  dim     = { 0.40, 0.43, 0.50 },
  remain  = { 0.45, 0.48, 0.56 },
  line    = { 1, 1, 1, 0.06 },
  glow    = { 0.545, 0.361, 0.965, 0.12 },
  selFill = { 0.545, 0.361, 0.965, 0.20 },
  wordbg  = { 0.100, 0.090, 0.160 },
  shade   = { 0.035, 0.040, 0.060, 0.88 },
}

local PLAYER_FACE = '(^o^)'

-- mode tab definitions (order + combo hint shown under each)
local TABS = {
  { id = 'LIGHT',  hint = 'tap >'  },
  { id = 'STRONG', hint = 'tap >>' },
  { id = 'BLOCK',  hint = 'tap <<' },
  { id = 'BOMB',   hint = 'tap vv' },
}

local fonts = {}
local btn   = { w = 240, h = 60 }

local function setColor(c) lg.setColor(c[1], c[2], c[3], c[4] or 1) end

local function printAt(text, font, x, y, limit, align, color)
  lg.setFont(font); setColor(color)
  lg.printf(text, x, y, limit, align or 'center')
end

local function panel(x, y, w, h, fill, border, bw, r)
  r = r or 10
  setColor(fill)
  lg.rectangle('fill', x, y, w, h, r, r)
  if border then
    setColor(border); lg.setLineWidth(bw or 1)
    lg.rectangle('line', x, y, w, h, r, r); lg.setLineWidth(1)
  end
end

-- segmented HP-style bar
local function segBar(x, y, w, h, frac, color)
  local segs = 14
  frac = math.max(0, math.min(1, frac))
  local gap = 3
  local sw = (w - gap * (segs - 1)) / segs
  local filled = math.floor(frac * segs + 0.5)
  for i = 0, segs - 1 do
    setColor(i < filled and color or C.panel2)
    lg.rectangle('fill', x + i * (sw + gap), y, sw, h, 2, 2)
  end
end

function ui.load()
  fonts.tiny  = lg.newFont(12)
  fonts.small = lg.newFont(14)
  fonts.stat  = lg.newFont(17)
  fonts.tab   = lg.newFont(18)
  fonts.name  = lg.newFont(19)
  fonts.face  = lg.newFont(32)
  fonts.word  = lg.newFont(42)
  fonts.huge  = lg.newFont(40)
  fonts.mid   = lg.newFont(20)
  lg.setBackgroundColor(C.bg)
  btn.x = (config.WIN_W - btn.w) / 2
  btn.y = 486          -- sits below the battle-report card
end

-- top HP card: small avatar + name + segmented HP + percent
local function drawTeamCard(x, y, w, h, name, face, hp, maxhp, accent)
  panel(x, y, w, h, C.panel1, C.line, 1, 10)
  local av = h - 24
  panel(x + 12, y + 12, av, av, C.panel2, nil, nil, 8)
  printAt(face, fonts.small, x + 12, y + 12 + (av - fonts.small:getHeight()) / 2, av, 'center', C.text)

  local tx = x + 12 + av + 12
  printAt(name, fonts.name, tx, y + 12, w - (tx - x) - 12, 'left', accent)
  local pct = math.floor(hp / maxhp * 100 + 0.5)
  local bw = w - (tx - x) - 58
  segBar(tx, y + h - 28, bw, 16, hp / maxhp, accent)
  printAt(pct .. '%', fonts.small, x + w - 52, y + h - 30, 42, 'right', C.text)
end

local function drawFighterCard(x, y, w, h, face, label, accent, flash)
  panel(x, y, w, h, C.panel1, flash and C.red or accent, 2, 12)
  printAt(face, fonts.face, x, y + h * 0.40 - fonts.face:getHeight() / 2, w, 'center', C.text)
  printAt(label, fonts.small, x, y + h - 26, w, 'center', accent)
end

local function drawFeed(game, x, y, w, h)
  panel(x, y, w, h, C.panel1, C.line, 1, 12)
  printAt('BATTLE FEED', fonts.small, x + 14, y + 10, w - 28, 'left', C.muted)
  local items = game.feed.items
  local ly = y + 36
  for i = 1, #items do
    local it = items[i]
    local col = (it.kind == 'enemy' and C.red)
             or (it.kind == 'crit' and C.purple2)
             or (it.kind == 'block' and C.muted)
             or C.green
    printAt(it.actor .. '  ' .. it.action, fonts.tiny, x + 14, ly, w - 28, 'left', C.text)
    printAt(it.detail, fonts.tiny, x + 14, ly, w - 28, 'right', col)
    ly = ly + 24
  end
end

-- active-mode meter (STRONG charge / BLOCK shield / BOMB power), centered
local function drawModeMeter(game, y)
  local W = config.WIN_W
  local atk = game:current()
  local label, frac, info = atk:hud()
  if not label then
    local cd = game:bombCooldownRemaining()
    if cd > 0 and not game.attacks.BOMB.armed then
      printAt(('BOMB COOLDOWN  %.1fs'):format(cd), fonts.small, 0, y + 4, W, 'center', C.dim)
    end
    return
  end
  printAt(info and (label .. '   ' .. info) or label, fonts.small, 0, y, W, 'center', C.muted)
  if frac then
    local bw = 520
    local bx = (W - bw) / 2
    panel(bx, y + 20, bw, 10, C.panel2, nil, nil, 5)
    setColor(frac >= 1 and C.white or C.purple)
    if frac > 0 then lg.rectangle('fill', bx, y + 20, bw * math.min(1, frac), 10, 5, 5) end
  end
end

local function drawWordBox(game, x, y, w, h)
  setColor(C.glow); lg.rectangle('fill', x - 5, y - 5, w + 10, h + 10, 18, 18)
  panel(x, y, w, h, C.wordbg, C.purple, 3, 14)

  lg.setFont(fonts.word)
  local ty = y + (h - fonts.word:getHeight()) / 2
  local text, index, wrong = game:current():prompt()
  if text then
    local typed = text:sub(1, index)
    local cur   = text:sub(index + 1, index + 1)
    local rest  = text:sub(index + 2)
    local curColor = wrong and C.red or C.white
    lg.printf({ C.green, typed, curColor, cur, C.remain, rest }, x, ty, w, 'center')
  else
    setColor(C.dim)
    lg.printf('select an attack to begin', x, ty, w, 'center')
  end
end

local function drawTabs(game, y)
  local W = config.WIN_W
  local tw, th, gap = 150, 44, 14
  local total = #TABS * tw + (#TABS - 1) * gap
  local x0 = (W - total) / 2
  for i, t in ipairs(TABS) do
    local x = x0 + (i - 1) * (tw + gap)
    local sel = game.mode == t.id
    if sel then
      panel(x, y, tw, th, C.selFill, C.purple, 2, 8)
    else
      panel(x, y, tw, th, C.panel1, nil, nil, 8)
    end
    printAt(sel and ('[ ' .. t.id .. ' ]') or t.id, fonts.tab, x, y + 5, tw, 'center', sel and C.white or C.muted)
    printAt(t.hint, fonts.tiny, x, y + th - 16, tw, 'center', sel and C.purple2 or C.dim)
  end
end

local function drawStats(game, y)
  local now = getTime()
  local wpm = math.floor(game.stats:wpm(now) + 0.5)
  local acc = math.floor(game.stats:accuracy() + 0.5)
  lg.setFont(fonts.stat)
  lg.printf({
    C.purple,  wpm .. ' WPM',
    C.dim,     '        ',
    C.green,   acc .. '% ACC',
    C.dim,     '        ',
    C.purple2, 'COMBO x' .. game.stats.combo,
  }, 0, y, config.WIN_W, 'center')
end

local function drawEndScreen(game)
  local W, H = config.WIN_W, config.WIN_H
  setColor(C.shade); lg.rectangle('fill', 0, 0, W, H)

  local s   = game.stats
  local win = game.result == 'win'

  -- title + flavor
  printAt(win and 'VICTORY' or 'DEFEAT', fonts.huge, 0, 50, W, 'center', win and C.green or C.red)
  printAt(win and 'king sloth naps again...  (-_-#)' or 'still half asleep...  (-_-#)',
    fonts.mid, 0, 98, W, 'center', C.muted)

  -- BATTLE REPORT card
  local cw = 520
  local cx, cy, ch = (W - cw) / 2, 138, 338
  panel(cx, cy, cw, ch, C.panel1, C.line, 1, 14)
  printAt('BATTLE REPORT', fonts.small, cx + 24, cy + 16, cw - 48, 'left', C.purple2)
  setColor(C.line); lg.rectangle('fill', cx + 24, cy + 40, cw - 48, 2)

  local rx, rw, ry = cx + 24, cw - 48, cy + 56
  local function row(label, value, col)
    printAt(label, fonts.small, rx, ry + 6, rw, 'left', C.muted)
    printAt(value, fonts.stat, rx, ry + 2, rw, 'right', col or C.text)
    ry = ry + 30
  end

  local dur = s:duration()
  row('RESULT',       win and 'VICTORY' or 'DEFEAT', win and C.green or C.red)
  row('TIME',         ('%d:%02d'):format(math.floor(dur / 60), math.floor(dur % 60)))
  row('WPM',          tostring(math.floor(s:wpm(getTime()) + 0.5)), C.purple)
  row('ACCURACY',     ('%d%%'):format(math.floor(s:accuracy() + 0.5)), C.green)
  row('KEYSTROKES',   s.correct .. ' / ' .. s.total)
  row('WORDS TYPED',  tostring(s.wordsDone))
  row('BEST COMBO',   'x' .. s.maxCombo, C.purple2)
  row('DAMAGE DEALT', tostring(math.floor(s.dealt + 0.5)), C.green)
  row('DAMAGE TAKEN', tostring(math.floor(s.taken + 0.5)), C.red)

  -- Play Again
  panel(btn.x, btn.y, btn.w, btn.h, C.selFill, C.purple, 3, 10)
  printAt('PLAY AGAIN', fonts.name, btn.x, btn.y + (btn.h - fonts.name:getHeight()) / 2, btn.w, 'center', C.white)
  printAt('(or press ENTER)', fonts.tiny, 0, btn.y + btn.h + 10, W, 'center', C.dim)
end

function ui.draw(game)
  local now = getTime()

  -- top HP cards: player (blue) left, KING SLOTH (red) right
  local pname, pface = game.character.name, game.character.face
  drawTeamCard(16, 16, 424, 78, pname, pface, game.player.hp, game.player.maxHp, C.blue)
  drawTeamCard(460, 16, 424, 78, game.dummy.name, game.dummy:faceArt(), game.dummy.hp, game.dummy.maxHp, C.red)

  -- battlefield: two fighter cards + combat feed on the right
  drawFighterCard(16, 104, 286, 188, pface, pname, C.blue, now < game.dummyFlashUntil)
  drawFighterCard(314, 104, 286, 188, game.dummy:faceArt(), game.dummy.name, C.red, false)
  drawFeed(game, 620, 104, 264, 188)

  -- reaction juice over the fighters
  if game.popupText and now < game.popupUntil then
    printAt(game.popupText, fonts.name, 314, 118, 286, 'center', C.purple2)
  end
  if now < game.dummyFlashUntil then
    printAt('INCOMING!', fonts.small, 16, 118, 286, 'center', C.red)
  end

  drawModeMeter(game, 300)
  drawWordBox(game, 16, 332, 868, 104)
  drawTabs(game, 448)
  drawStats(game, 506)

  if not game.running then drawEndScreen(game) end
end

function ui.hitPlayAgain(x, y)
  return x >= btn.x and x <= btn.x + btn.w and y >= btn.y and y <= btn.y + btn.h
end

-- ===== character select screen ===================================

function ui.drawSelect(index, list)
  local W, H = config.WIN_W, config.WIN_H

  printAt('CHOOSE YOUR FIGHTER', fonts.huge, 0, 40, W, 'center', C.purple2)
  printAt('a very serious and dignified combat tournament', fonts.small, 0, 90, W, 'center', C.muted)

  local n        = #list
  local cw, gap  = 204, 12
  local total    = n * cw + (n - 1) * gap
  local x0       = (W - total) / 2
  local cy, ch   = 130, 360

  for i, char in ipairs(list) do
    local x   = x0 + (i - 1) * (cw + gap)
    local sel = (i == index)

    if sel then
      setColor(C.glow); lg.rectangle('fill', x - 5, cy - 5, cw + 10, ch + 10, 16, 16)
      panel(x, cy, cw, ch, C.selFill, C.purple, 3, 14)
    else
      panel(x, cy, cw, ch, C.panel1, C.line, 1, 14)
    end

    printAt(char.face, fonts.face, x, cy + 24, cw, 'center', sel and C.white or C.text)
    printAt(char.name, fonts.name, x + 8, cy + 84, cw - 16, 'center', sel and C.purple2 or C.text)
    printAt(char.tagline, fonts.tiny, x + 12, cy + 116, cw - 24, 'center', C.muted)

    -- move labels (light / medium / strong) -- labels only, not the pools
    local my = cy + 206
    local function moveRow(tier, m)
      printAt(tier, fonts.tiny, x + 16, my, cw - 32, 'left', C.dim)
      printAt(m.label, fonts.small, x + 16, my + 13, cw - 32, 'left', sel and C.text or C.muted)
      my = my + 46
    end
    moveRow('LIGHT',  char.moves.light)
    moveRow('MEDIUM', char.moves.medium)
    moveRow('STRONG', char.moves.strong)
  end

  printAt('<-  ->  to choose          ENTER  to fight', fonts.mid, 0, H - 50, W, 'center', C.text)
end

return ui
