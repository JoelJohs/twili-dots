-- Window management binds

-- Promote focused window to master (master layout)
hl.bind(
    CONFIG.keys.mainMod .. " + BACKSPACE",
    hl.dsp.layout("swapwithmaster master ignoremaster")
)

-- Close (soft)
hl.bind(
    CONFIG.keys.mainMod .. " + Q",
    hl.dsp.window.close()
)

-- Force close
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + Q",
    hl.dsp.exec_raw("killactive")
)

-- Toggle floating
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + V",
    hl.dsp.window.float({ action = "toggle" })
)

-- Fullscreen
hl.bind(
    CONFIG.keys.mainMod .. " + F",
    hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" })
)

-- Pseudotile
hl.bind(
    CONFIG.keys.mainMod .. " + ALT + P",
    hl.dsp.window.pseudo()
)

-- Toggle group (tabbing)
hl.bind(
    CONFIG.keys.mainMod .. " + T",
    hl.dsp.exec_raw("togglegroup")
)

-- Pin window
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + P",
    hl.dsp.window.pin()
)

-- Picture-in-Picture (float + pin)
hl.bind(
    CONFIG.keys.mainMod .. " + ALT + V",
    function()
        hl.dispatch(hl.dsp.window.float({ action = "on" }))
        hl.dispatch(hl.dsp.window.pin({ action = "on" }))
    end
)

-- Cycle group tabs
hl.bind(
    "ALT + TAB",
    hl.dsp.window.cycle_next(),
    { repeating = true }
)

hl.bind(
    "SHIFT + ALT + TAB",
    hl.dsp.window.cycle_next({ next = false }),
    { repeating = true }
)

-- Lock group
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + Comma",
    hl.dsp.group.lock()
)
