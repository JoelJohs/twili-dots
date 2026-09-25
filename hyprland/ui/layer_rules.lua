-- Layer rules for Twili shell panels
-- Blur on twili-bar (horizontal bar at top)
hl.layer_rule({
    match = { namespace = "twili-bar" },
    blur = true,
    ignore_alpha = 0.2,
})

-- Blur on twili-panel (floating panels)
hl.layer_rule({
    match = { namespace = "twili-panel" },
    blur = true,
    ignore_alpha = 0.2,
})
