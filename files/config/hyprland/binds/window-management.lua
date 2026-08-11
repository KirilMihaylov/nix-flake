---@param key string
---@param dsp HL.Dispatcher|fun():nil
---@param flags table?
---@return nil
local function bind(key, dsp, flags)
  hl.bind(PRIMARY_MOD .. " + " .. key, dsp, flags)
end

---@param key string
---@param dsp HL.Dispatcher|fun():nil
---@param flags table?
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

local window = dsp.window

local LEFT_CLICK = "mouse:272"
local RIGHT_CLICK = "mouse:273"

bind("BracketLeft", dsp.layout("colresize -conf"))
bind("BracketRight", dsp.layout("colresize +conf"))
bind("F", window.fullscreen({ action = "toggle", mode = "maximized" }))
bind("P", window.pin({ action = "toggle", }))
bind("Q", window.close())
bind("V", window.float({ action = "toggle", }))
bind(LEFT_CLICK, window.drag())
bind(RIGHT_CLICK, window.resize())

bind_with_secondary("F", window.fullscreen({ action = "toggle", mode = "fullscreen" }))
bind_with_secondary("down", function()
  local ws = get_active_ws()

  if ws ~= nil and ws.windows <= 1 and get_ws("+1") == nil then return end

  dispatch(window.move({ workspace = "+1", }))
end)
bind_with_secondary("left", window.swap({ direction = "left", }))
bind_with_secondary("right", window.swap({ direction = "right", }))
bind_with_secondary("up", function()
  local ws = get_active_ws()

  if ws == nil or (ws.id == 2 and ws.windows == 1) then return end

  dispatch(window.move({ workspace = "-1", }))
end)
