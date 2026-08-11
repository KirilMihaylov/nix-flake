---@param key string
---@param cmd string
---@param repeating true?
---@return nil
local function bind(key, cmd, repeating)
  hl.bind(key, hl.dsp.exec_raw(cmd), { locked = true, repeating = repeating, })
end

bind(
  "XF86AudioLowerVolume",
  NOCTALIA_BINARY .. " msg volume-down",
  true
)
bind(
  "XF86AudioMicMute",
  NOCTALIA_BINARY .. " msg mic-mute",
  true
)
bind(
  "XF86AudioMute",
  NOCTALIA_BINARY .. " msg volume-mute",
  true
)
bind(
  "XF86AudioNext",
  NOCTALIA_BINARY .. " msg media next"
)
bind(
  "XF86AudioPause",
  NOCTALIA_BINARY .. " msg media toggle"
)
bind(
  "XF86AudioPlay",
  NOCTALIA_BINARY .. " msg media toggle"
)
bind(
  "XF86AudioPrev",
  NOCTALIA_BINARY .. " msg media previous"
)
bind(
  "XF86AudioRaiseVolume",
  NOCTALIA_BINARY .. " msg volume-up",
  true
)
bind(
  "XF86AudioStop",
  NOCTALIA_BINARY .. " msg media stop"
)
