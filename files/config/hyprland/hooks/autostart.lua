local
dispatch,
dsp,
on =
    hl.dispatch,
    hl.dsp,
    hl.on

local exec_raw = dsp.exec_raw

local function callback()
  dispatch(exec_raw(NOCTALIA_BINARY))
end

on("hyprland.start", callback)
