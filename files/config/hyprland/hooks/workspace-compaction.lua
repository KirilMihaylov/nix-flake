local
get_active_ws,
get_ws,
get_wss,
on,
workspace =
    hl.get_active_workspace,
    hl.get_workspace,
    hl.get_workspaces,
    hl.on,
    hl.dsp.workspace

---@return HL.Workspace[]
local function workspaces()
  local wss = get_wss()

  local index = #wss

  while index ~= 0 do
    if wss[index].id == nil then
      table.remove(wss, index)
    end

    index = index - 1
  end

  table.sort(wss, function(lhs, rhs) return lhs.id < rhs.id end)

  return wss
end

---@return nil
local function window_destroy()
  local ws = get_active_ws()

  if ws ~= nil and ws.id == 2 and ws.is_empty and get_ws("+1") == nil then
    hl.dispatch(hl.dsp.focus({ workspace = "1" }))
  end
end

---@param wnd HL.Window
---@return nil
local function window_move_or_open(wnd)
  local ws = wnd.workspace

  if ws == nil or ws.id ~= 1 then return end

  local wss = workspaces()

  local index = #wss

  while index ~= 0 do
    hl.dispatch(workspace.change_id({ workspace = wss[index].id, id = index + 1 }))

    index = index - 1
  end
end

---@return nil
local function workspace_removed()
  local wss = workspaces()

  local index = 1

  local offset = 1

  local wss_len = #wss

  while index <= wss_len do
    if wss[index].id == 1 then
      offset = 0
    else
      hl.dispatch(hl.dsp.workspace.change_id({ workspace = wss[index].id, id = index + offset, }))
    end

    index = index + 1
  end
end

on("window.destroy", window_destroy)
on("window.move_to_workspace", window_move_or_open)
on("window.open_early", window_move_or_open)
on("workspace.removed", workspace_removed)
