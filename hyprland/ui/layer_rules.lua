-- Layer rules for Twili shell panels
-- Disable compositor popin on Quickshell layer surfaces (namespace: twili:*)
-- so that QML handles internal micro-animations cleanly without double-zoom distortion.
hl.layer_rule({
    match = { namespace = "^twili:.*" },
    no_anim = true,
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili:bar" },
    no_anim = true,
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili:dashboard" },
    no_anim = true,
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili:session" },
    no_anim = true,
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili:quicksettings" },
    no_anim = true,
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili:notifications" },
    no_anim = true,
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili:launcher" },
    no_anim = true,
    blur = true,
    ignore_alpha = 0.25,
})

-- Legacy compatibility
hl.layer_rule({
    match = { namespace = "twili-bar" },
    no_anim = true,
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili-panel" },
    no_anim = true,
    blur = true,
    ignore_alpha = 0.25,
})

