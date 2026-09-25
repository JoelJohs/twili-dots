-- Mouse binds

-- Drag window
hl.bind(
    CONFIG.keys.mainMod .. " + mouse:272",
    hl.dsp.window.drag(),
    { mouse = true }
)

-- Resize window
hl.bind(
    CONFIG.keys.mainMod .. " + mouse:273",
    hl.dsp.window.resize(),
    { mouse = true }
)
