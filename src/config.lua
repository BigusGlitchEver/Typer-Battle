-- Central tuning knobs. No magic numbers anywhere else in the codebase:
-- every module pulls its constants from here.
return {
  -- window
  WIN_W = 900,
  WIN_H = 600,

  -- timing (seconds)
  COMBO_WINDOW  = 0.25,   -- max gap between arrow taps to count as a combo
  POPUP_TIME    = 0.80,   -- hit popup / "DUMMY ATTACKS!" flash lifetime
  HURT_TIME     = 1.00,   -- how long the dummy shows its hurt face
  JUMP_TIME     = 0.35,   -- jump state-flag duration
  BOMB_FUSE     = 3.00,   -- armed -> auto-detonate
  BOMB_COOLDOWN = 6.00,   -- after detonation before it can re-arm
  DUMMY_MIN     = 4.00,   -- dummy attacks every 4..7s
  DUMMY_MAX     = 7.00,

  -- health
  MAX_HP = 100,

  -- damage / scaling
  DUMMY_DAMAGE = 12,
  LIGHT_DAMAGE = 8,
  STRONG_BASE  = 20,
  STRONG_PER   = 10,
  STRONG_CAP   = 120,
  STRONG_BARMAX = 10,     -- phrases that fill the charge bar (=cap)
  BOMB_BASE    = 5,
  BOMB_PER     = 3,
  BOMB_MAX     = 20,      -- max click power
  BLOCK_MAX    = 20,      -- max shield integrity
  BLOCK_DRAIN  = 3,       -- shield lost per absorbed hit
}
