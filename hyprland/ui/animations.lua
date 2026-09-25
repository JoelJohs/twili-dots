-- Animation curves and per-leaf animation config
hl.config({
    animations = { enabled = true },
})

-- Bezier curves
hl.curve("standard",                  { type = "bezier", points = { { 0.2, 0 }, { 0, 1 } } })
hl.curve("emphasizedAccel",           { type = "bezier", points = { { 0.3, 0 }, { 0.8, 0.15 } } })
hl.curve("emphasizedDecel",           { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("specialWorkSwitch",         { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("expressiveFastSpatial",     { type = "bezier", points = { { 0.42, 1.67 }, { 0.21, 0.90 } } })
hl.curve("expressiveSlowSpatial",     { type = "bezier", points = { { 0.39, 1.29 }, { 0.35, 0.98 } } })
hl.curve("expressiveDefaultSpatial",  { type = "bezier", points = { { 0.38, 1.21 }, { 0.22, 1.00 } } })
hl.curve("menu_accel",                { type = "bezier", points = { { 0.52, 0.03 }, { 0.72, 0.08 } } })

-- Windows
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 3,  bezier = "emphasizedDecel", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2,  bezier = "emphasizedDecel", style = "popin 90%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 6,  bezier = "standard" })

-- Workspaces
hl.animation({ leaf = "workspaces",       enabled = true, speed = 5,  bezier = "standard" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4,  bezier = "specialWorkSwitch", style = "slidefadevert 15%" })

-- Layers (overlays, launcher, etc.)
hl.animation({ leaf = "layersIn",   enabled = true, speed = 2.7, bezier = "emphasizedDecel", style = "popin 93%" })
hl.animation({ leaf = "layersOut",  enabled = true, speed = 2.4, bezier = "menu_accel",      style = "popin 94%" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 5,   bezier = "standard" })

-- Fade
hl.animation({ leaf = "fade",    enabled = true, speed = 6, bezier = "standard" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 6, bezier = "standard" })
hl.animation({ leaf = "border",  enabled = true, speed = 6, bezier = "standard" })
