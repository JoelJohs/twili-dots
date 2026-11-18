-- System binds

-- Color picker
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + C",
    hl.dsp.exec_cmd("hyprpicker -a")
)

-- Screenshot (full screen with Shift + Print, frozen region with Print)
hl.bind(
    "SHIFT + Print",
    hl.dsp.exec_cmd("twili screenshot")
)

hl.bind(
    "Print",
    hl.dsp.exec_cmd("twili screenshot -r -f")
)

-- Lock screen
hl.bind(
    CONFIG.keys.mainMod .. " + L",
    hl.dsp.exec_cmd("quickshell ipc call lock lock || pidof hyprlock || hyprlock")
)

-- Lock screen on laptop lid close
hl.bind(
    "switch:on:Lid Switch",
    hl.dsp.exec_cmd("quickshell ipc call lock lock || pidof hyprlock || hyprlock"),
    { locked = true }
)

-- Lock screen (fallback explícito)
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + L",
    hl.dsp.exec_cmd("hyprlock")
)

-- Reload Hyprland
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + R",
    hl.dsp.exec_cmd("hyprctl reload")
)

-- Session dialog
hl.bind(
    "CTRL + ALT + Delete",
    hl.dsp.exec_cmd("loginctl lock-session")
)

-- Glyph / Emoji picker
hl.bind(
    CONFIG.keys.mainMod .. " + Period",
    hl.dsp.exec_cmd("quickshell ipc call glyphpicker toggle")
)


