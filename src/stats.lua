-- Live typing + battle performance: accuracy, WPM, combo streak, words typed,
-- damage dealt/taken, and battle duration. Fed by TypingAttack (keystrokes /
-- completions) and Game (damage). Read by the UI stats bar and battle report.
local class = require 'lib.middleclass'

local Stats = class('Stats')

function Stats:initialize()
  self.total     = 0      -- keystrokes attempted
  self.correct   = 0      -- keystrokes that matched
  self.combo     = 0      -- current clean-completion streak
  self.maxCombo  = 0      -- best streak this battle
  self.wordsDone = 0      -- words/phrases fully completed
  self.dealt     = 0      -- total damage dealt to KING SLOTH
  self.taken     = 0      -- total damage taken from KING SLOTH
  self.started   = nil    -- first keystroke timestamp
  self.ended     = nil    -- battle-end timestamp (freezes WPM/duration)
end

function Stats:recordKey(correct, now)
  if not self.started then self.started = now end
  self.total = self.total + 1
  if correct then
    self.correct = self.correct + 1
  else
    self.combo = 0        -- a typo breaks the streak
  end
end

function Stats:completeWord()
  self.combo = self.combo + 1
  if self.combo > self.maxCombo then self.maxCombo = self.combo end
  self.wordsDone = self.wordsDone + 1
end

function Stats:addDealt(n) self.dealt = self.dealt + n end
function Stats:addTaken(n) self.taken = self.taken + n end
function Stats:finish(now) self.ended = now end   -- called once when the game ends

function Stats:accuracy()
  if self.total == 0 then return 100 end
  return self.correct / self.total * 100
end

-- Uses the frozen end time once the battle is over, so the report is stable.
function Stats:wpm(now)
  if not self.started then return 0 end
  local t = self.ended or now
  local mins = (t - self.started) / 60
  if mins <= 0 then return 0 end
  return (self.correct / 5) / mins
end

function Stats:duration()
  if not self.started then return 0 end
  local t = self.ended or self.started
  return math.max(0, t - self.started)
end

return Stats
