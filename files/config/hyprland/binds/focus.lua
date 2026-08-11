---@param key string
---@param dsp HL.Dispatcher|fun():nil
---@param flags HL.BindOptions?
---@return nil
local function bind(key, dsp, flags)
  hl.bind(PRIMARY_MOD .. " + " .. key, dsp, flags)
end

---@param key string
---@param dsp HL.Dispatcher|fun():nil
---@param flags HL.BindOptions?
---@return nil
local function bind_with_secondary(key, dsp, flags)
  bind(SECONDARY_MOD .. " + " .. key, dsp, flags)
end

local
dispatch,
dsp,
get_active_ws,
get_ws =
    hl.dispatch,
    hl.dsp,
    hl.get_active_workspace,
    hl.get_workspace

local
cycle_next,
focus,
layout =
    dsp.window.cycle_next,
    dsp.focus,
    dsp.layout

local function focus_down()
  local ws = get_active_ws()

  if ws == nil or (ws.is_empty and get_ws("+1") == nil) then return end

  dispatch(focus({ workspace = "+1", }))
end

local focus_up = focus({ workspace = "-1", })

bind("down", focus_down)
bind("left", layout("focus l"))
bind("mouse_down", focus_down)
bind("mouse_up", focus_up)
bind("right", layout("focus r"))
bind("Tab", cycle_next({ float = true, next = true, tiled = true, }))
bind("up", focus_up)
bind("X", focus_down)
bind("Z", focus_up)

bind_with_secondary("Tab", cycle_next({ float = true, next = false, tiled = true, }))
