-- Animation curves and per-leaf animation config
-- Soft, fluid motion calibrated for 60Hz (Vega 3)
hl.config({
    animations = { enabled = true },
})

-- Bezier curves
hl.curve("standard",        { type = "bezier", points = { { 0.2, 0 }, { 0, 1 } } })
hl.curve("emphasizedDecel", { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("softOut",         { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })

-- Windows
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 4.2, bezier = "emphasizedDecel", style = "popin 80%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 3.6, bezier = "softOut",         style = "popin 80%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4.8, bezier = "emphasizedDecel", style = "slide" })

-- Workspaces
hl.animation({ leaf = "workspaces",          enabled = true, speed = 4.8, bezier = "emphasizedDecel", style = "slide" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 4.2, bezier = "emphasizedDecel", style = "slidefadevert 15%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 3.4, bezier = "softOut",         style = "slidefadevert 15%" })

-- Layers (non-Twili overlays; ^twili:.* uses no_anim in layer_rules.lua)
hl.animation({ leaf = "layersIn",   enabled = true, speed = 3.5, bezier = "emphasizedDecel", style = "fade" })
hl.animation({ leaf = "layersOut",  enabled = true, speed = 3.0, bezier = "softOut",         style = "fade" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 3.5, bezier = "standard" })

-- Fade & Border
hl.animation({ leaf = "fadeIn",  enabled = true, speed = 3.8, bezier = "emphasizedDecel" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3.4, bezier = "softOut" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 4.0, bezier = "standard" })
hl.animation({ leaf = "border",  enabled = true, speed = 4.5, bezier = "standard" })
