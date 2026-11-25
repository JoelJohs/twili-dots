-- Animation curves and per-leaf animation config
-- Calibrated to 60Hz (Vega 3) and aligned with Quickshell Theme.qml (180-400ms)
hl.config({
    animations = { enabled = true },
})

-- Bezier curves (match Theme.curveDecel / Theme.curveAccel)
hl.curve("standard",        { type = "bezier", points = { { 0.2, 0 }, { 0, 1 } } })
hl.curve("emphasizedAccel", { type = "bezier", points = { { 0.3, 0 }, { 0.8, 0.15 } } })
hl.curve("emphasizedDecel", { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })

-- Windows
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 3.2, bezier = "emphasizedDecel", style = "popin 85%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 2.0, bezier = "emphasizedAccel", style = "popin 90%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3.5, bezier = "emphasizedDecel", style = "slide" })

-- Workspaces
hl.animation({ leaf = "workspaces",          enabled = true, speed = 4.0, bezier = "emphasizedDecel", style = "slide" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 3.0, bezier = "emphasizedDecel", style = "slidefadevert 15%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2.0, bezier = "emphasizedAccel", style = "slidefadevert 15%" })

-- Layers (non-Twili overlays; ^twili:.* uses no_anim in layer_rules.lua)
hl.animation({ leaf = "layersIn",   enabled = true, speed = 2.5, bezier = "emphasizedDecel", style = "fade" })
hl.animation({ leaf = "layersOut",  enabled = true, speed = 1.8, bezier = "emphasizedAccel", style = "fade" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 2.5, bezier = "standard" })

-- Fade & Border
hl.animation({ leaf = "fadeIn",  enabled = true, speed = 2.8, bezier = "emphasizedDecel" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.8, bezier = "emphasizedAccel" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 3.0, bezier = "standard" })
hl.animation({ leaf = "border",  enabled = true, speed = 4.0, bezier = "standard" })
