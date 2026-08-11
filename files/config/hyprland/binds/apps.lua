---@param key string
---@param cmd string
---@return nil
local function bind(key, cmd)
  hl.bind(PRIMARY_MOD .. " + " .. key, hl.dsp.exec_raw(cmd))
end

bind("D", APP_LAUNCHER_BINARY)
bind("E", FILE_EXPLORER_BINARY)
bind("T", TERMINAL_BINARY)
