-- Navigation binds

-- Workspace scroll
hl.bind(
    CONFIG.keys.mainMod .. " + mouse_down",
    hl.dsp.focus({ workspace = "-1" })
)

hl.bind(
    CONFIG.keys.mainMod .. " + mouse_up",
    hl.dsp.focus({ workspace = "+1" })
)

-- Workspace keyboard
hl.bind(
    CONFIG.keys.mainMod .. " + Page_Up",
    hl.dsp.focus({ workspace = "-1" }),
    { repeating = true }
)

hl.bind(
    CONFIG.keys.mainMod .. " + Page_Down",
    hl.dsp.focus({ workspace = "+1" }),
    { repeating = true }
)

-- Move window to workspace
hl.bind(
    CONFIG.keys.mainMod .. " + ALT + Page_Up",
    hl.dsp.window.move({ workspace = "-1" }),
    { repeating = true }
)

hl.bind(
    CONFIG.keys.mainMod .. " + ALT + Page_Down",
    hl.dsp.window.move({ workspace = "+1" }),
    { repeating = true }
)

-- Center floating window
hl.bind(
    CONFIG.keys.mainMod .. " + CTRL + backslash",
    hl.dsp.window.center()
)

-- Focus navigation
hl.bind(
    CONFIG.keys.mainMod .. " + LEFT",
    hl.dsp.focus({ direction = "l" })
)

hl.bind(
    CONFIG.keys.mainMod .. " + RIGHT",
    hl.dsp.focus({ direction = "r" })
)

hl.bind(
    CONFIG.keys.mainMod .. " + UP",
    hl.dsp.focus({ direction = "u" })
)

hl.bind(
    CONFIG.keys.mainMod .. " + DOWN",
    hl.dsp.focus({ direction = "d" })
)

-- Move window
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + LEFT",
    hl.dsp.window.move({ direction = "l" })
)

hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + RIGHT",
    hl.dsp.window.move({ direction = "r" })
)

hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + UP",
    hl.dsp.window.move({ direction = "u" })
)

hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + DOWN",
    hl.dsp.window.move({ direction = "d" })
)
