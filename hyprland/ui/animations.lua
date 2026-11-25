-- Animation curves and per-leaf animation config
hl.config({
    animations = { enabled = true },
})

-- Bezier curves
hl.curve("standard",                  { type = "bezier", points = { { 0.2, 0 }, { 0, 1 } } })
hl.curve("emphasizedAccel",           { type = "bezier", points = { { 0.3, 0 }, { 0.8, 0.15 } } })
hl.curve("emphasizedDecel",           { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("specialWorkSwitch",         { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })

-- Windows
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 4,   bezier = "emphasizedDecel", style = "popin 85%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3.5, bezier = "emphasizedAccel", style = "popin 90%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 6,  bezier = "standard" })

-- Workspaces
hl.animation({ leaf = "workspaces",       enabled = true, speed = 5,  bezier = "standard" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4,  bezier = "specialWorkSwitch", style = "slidefadevert 15%" })

-- Layers (overlays, launcher, etc.)
hl.animation({ leaf = "layersIn",   enabled = true, speed = 3.5, bezier = "emphasizedDecel", style = "fade" })
hl.animation({ leaf = "layersOut",  enabled = true, speed = 3,   bezier = "emphasizedAccel", style = "fade" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 5,   bezier = "standard" })

-- Fade
hl.animation({ leaf = "fade",    enabled = true, speed = 6, bezier = "standard" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 6, bezier = "standard" })
hl.animation({ leaf = "border",  enabled = true, speed = 6, bezier = "standard" })
