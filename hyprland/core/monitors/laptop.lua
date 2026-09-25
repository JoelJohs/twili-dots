-- Monitor configuration for Twili laptop
hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@60",
    position = "0x0",
    scale    = 1,
})

-- Any connected projector/monitor not explicitly listed is placed to the
-- right at its preferred mode. Runtime presentation choices live in Twili.
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})
