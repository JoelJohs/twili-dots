-- Window resize binds

hl.bind(
    CONFIG.keys.mainMod .. " + CTRL + LEFT",
    hl.dsp.window.resize({ x = -50, y = 0, relative = true }),
    { repeating = true }
)

hl.bind(
    CONFIG.keys.mainMod .. " + CTRL + RIGHT",
    hl.dsp.window.resize({ x = 50, y = 0, relative = true }),
    { repeating = true }
)

hl.bind(
    CONFIG.keys.mainMod .. " + CTRL + UP",
    hl.dsp.window.resize({ x = 0, y = -50, relative = true }),
    { repeating = true }
)

hl.bind(
    CONFIG.keys.mainMod .. " + CTRL + DOWN",
    hl.dsp.window.resize({ x = 0, y = 50, relative = true }),
    { repeating = true }
)
