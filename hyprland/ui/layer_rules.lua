-- Layer rules for Twili shell panels
-- Disable compositor popin on Quickshell layer surfaces (namespace: twili:*)
-- so that QML handles internal micro-animations cleanly without double-zoom distortion.
hl.layer_rule({
    match = { namespace = "^twili:.*" },
    no_anim = true,
})

-- Targeted Kawase blur on floating and translucent shell surfaces.
-- Eliminates redundant double-blur passes on overlays (e.g. twili:dashboard sits on
-- already-blurred twili:bar notch) and heavy 60fps animations (twili:visualizer).
local blurred_surfaces = {
    "twili:bar",
    "twili:launcher",
    "twili:session",
    "twili:quicksettings",
    "twili:notifications",
    "twili:wallpaper-drawer",
    "twili:dynamic-island",
    "twili-bar",
    "twili-panel",
}

for _, ns in ipairs(blurred_surfaces) do
    hl.layer_rule({
        match = { namespace = ns },
        blur = true,
        ignore_alpha = 0.35,
    })
end

hl.layer_rule({
    match = { namespace = "selection|wayfreeze|hyprpicker" },
    animation = "fade",
})


