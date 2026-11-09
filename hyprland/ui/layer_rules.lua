-- Layer rules for Twili shell panels
-- Enable dual-kawase blur across all Quickshell layer surfaces (namespace: twili:*)
hl.layer_rule({
    match = { namespace = "^twili:.*" },
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili:bar" },
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili:dashboard" },
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili:session" },
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili:quicksettings" },
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili:notifications" },
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili:launcher" },
    blur = true,
    ignore_alpha = 0.25,
})

-- Legacy compatibility
hl.layer_rule({
    match = { namespace = "twili-bar" },
    blur = true,
    ignore_alpha = 0.25,
})

hl.layer_rule({
    match = { namespace = "twili-panel" },
    blur = true,
    ignore_alpha = 0.25,
})

