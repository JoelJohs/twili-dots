-- System binds

-- Color picker
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + C",
    hl.dsp.exec_cmd("hyprpicker -a")
)

-- Screenshot (region with Print)
hl.bind(
    "PRINT",
    hl.dsp.exec_cmd("~/.config/hypr/binds/screenshot.sh region")
)
hl.bind(
    "Print",
    hl.dsp.exec_cmd("~/.config/hypr/binds/screenshot.sh region")
)

-- Screenshot (full screen with Shift + Print)
hl.bind(
    "SHIFT + PRINT",
    hl.dsp.exec_cmd("~/.config/hypr/binds/screenshot.sh full")
)
hl.bind(
    "SHIFT + Print",
    hl.dsp.exec_cmd("~/.config/hypr/binds/screenshot.sh full")
)
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + PRINT",
    hl.dsp.exec_cmd("~/.config/hypr/binds/screenshot.sh full")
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


