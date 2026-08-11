---@param key string
---@param cmd string
---@return nil
local function bind(key, cmd)
  hl.bind(PRIMARY_MOD .. " + " .. key, hl.dsp.exec_raw(cmd))
end

bind("L", LOGINCTL_BINARY .. " lock-session")
