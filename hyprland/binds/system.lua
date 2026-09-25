-- System binds

-- Color picker
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + C",
    hl.dsp.exec_cmd("hyprpicker -a")
)

-- Screenshot (region)
hl.bind(
    "PRINT",
    hl.dsp.exec_cmd("twili screenshot region --clipboard")
)

-- Screenshot (full output)
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + PRINT",
    hl.dsp.exec_cmd("twili screenshot output --clipboard")
)

-- Lock screen
hl.bind(
    CONFIG.keys.mainMod .. " + L",
    hl.dsp.exec_cmd("pidof hyprlock || hyprlock")
)

-- Reload Hyprland
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + R",
    hl.dsp.exec_cmd("hyprctl reload")
)

-- Suspend
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + L",
    hl.dsp.exec_cmd("systemctl suspend-then-hibernate"),
    { locked = true }
)

-- Session dialog
hl.bind(
    "CTRL + ALT + Delete",
    hl.dsp.exec_cmd("loginctl lock-session")
)

-- Emoji picker
hl.bind(
    CONFIG.keys.mainMod .. " + Period",
    hl.dsp.exec_cmd("fuzzel -show emoji")
)

-- Twili discovery
hl.bind(
    CONFIG.keys.mainMod .. " + SPACE",
    hl.dsp.exec_cmd("qs -c twili ipc call discovery open applications")
)
hl.bind(
    CONFIG.keys.mainMod .. " + TAB",
    hl.dsp.exec_cmd("qs -c twili ipc call discovery open windows")
)

-- Clipboard history
hl.bind(
    CONFIG.keys.mainMod .. " + V",
    hl.dsp.exec_cmd("qs -c twili ipc call discovery open clipboard")
)
hl.bind(
    CONFIG.keys.mainMod .. " + COMMA",
    hl.dsp.exec_cmd("qs -c twili ipc call discovery open settings")
)
