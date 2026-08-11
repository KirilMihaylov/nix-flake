---@param key string
---@param cmd string
---@return nil
local function bind(key, cmd)
  hl.bind(key, hl.dsp.exec_raw(cmd), { locked = true, repeating = true, })
end

bind("XF86MonBrightnessUp", NOCTALIA_BINARY .. " msg brightness-up")
bind("XF86MonBrightnessDown", NOCTALIA_BINARY .. " msg brightness-down")
