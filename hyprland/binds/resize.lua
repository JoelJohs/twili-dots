-- Window resize binds

hl.bind(
    CONFIG.keys.mainMod .. " + CTRL + LEFT",
    hl.dsp.exec_raw("resizeactive -50 0"),
    { repeating = true }
)

hl.bind(
    CONFIG.keys.mainMod .. " + CTRL + RIGHT",
    hl.dsp.exec_raw("resizeactive 50 0"),
    { repeating = true }
)

hl.bind(
    CONFIG.keys.mainMod .. " + CTRL + UP",
    hl.dsp.exec_raw("resizeactive 0 -50"),
    { repeating = true }
)

hl.bind(
    CONFIG.keys.mainMod .. " + CTRL + DOWN",
    hl.dsp.exec_raw("resizeactive 0 50"),
    { repeating = true }
)
