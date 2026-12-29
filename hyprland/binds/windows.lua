-- Window management binds

-- Swap focused window with master (master layout)
hl.bind(
    CONFIG.keys.mainMod .. " + BACKSPACE",
    hl.dsp.layout("swapwithmaster master")
)

-- Close (soft)
hl.bind(
    CONFIG.keys.mainMod .. " + Q",
    hl.dsp.window.close()
)

-- Force close
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + Q",
    hl.dsp.window.kill()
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
    hl.dsp.group.toggle()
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

-- Window switcher (Quickshell): Alt+Tab steps, releasing Alt focuses
hl.bind(
    "ALT + TAB",
    hl.dsp.global("quickshell:switcherNext"),
    { repeating = true }
)

hl.bind(
    "SHIFT + ALT + TAB",
    hl.dsp.global("quickshell:switcherPrev"),
    { repeating = true }
)

hl.bind(
    "ALT_L",
    hl.dsp.global("quickshell:switcherCommit"),
    { release = true, ignore_mods = true, transparent = true, non_consuming = true }
)

-- Lock group
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + Comma",
    hl.dsp.group.lock()
)
