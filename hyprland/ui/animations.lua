-- Animation curves and per-leaf animation config
-- Soft, fluid motion calibrated for 60Hz (Vega 3); nothing exceeds 350 ms (speed <= 3.5).
hl.config({
    animations = { enabled = true },
})

-- Bezier curves (openOvershoot has <= 3% bounce, used only when opening windows)
hl.curve("standard",        { type = "bezier", points = { { 0.2, 0 }, { 0, 1 } } })
hl.curve("emphasizedDecel", { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("openOvershoot",   { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.03 } } })
hl.curve("softOut",         { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })

-- Windows (enter from 88% with <= 3% overshoot; exit without overshoot)
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 3.2, bezier = "openOvershoot",   style = "popin 88%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 2.6, bezier = "softOut",         style = "popin 88%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3.2, bezier = "emphasizedDecel", style = "slide" })

-- Workspaces (slide with fade)
hl.animation({ leaf = "workspaces",          enabled = true, speed = 3.4, bezier = "emphasizedDecel", style = "slidefade 15%" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 3.2, bezier = "emphasizedDecel", style = "slidefadevert 15%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2.6, bezier = "softOut",         style = "slidefadevert 15%" })

-- Layers (non-Twili overlays; ^twili:.* uses no_anim in layer_rules.lua)
hl.animation({ leaf = "layersIn",   enabled = true, speed = 2.8, bezier = "emphasizedDecel", style = "fade" })
hl.animation({ leaf = "layersOut",  enabled = true, speed = 2.4, bezier = "softOut",         style = "fade" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 2.8, bezier = "standard" })

-- Fade & Border (no borderangle loop)
hl.animation({ leaf = "fadeIn",  enabled = true, speed = 3.0, bezier = "emphasizedDecel" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 2.6, bezier = "softOut" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 3.0, bezier = "standard" })
hl.animation({ leaf = "border",  enabled = true, speed = 3.2, bezier = "standard" })
