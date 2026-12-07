-- Twili central configuration table
-- All defaults live here. Components reference CONFIG.* for values.

CONFIG = {
    programs = {
        terminal    = "kitty",
        browser     = "zen-browser",
        fileManager = "dolphin",
        fileManagerSecondary = "thunar",
        editor      = "code",
    },
    keys = {
        mainMod = "SUPER",
    },
    layout = {
        gaps_in          = 5,
        gaps_out         = 10,
        gaps_workspaces  = 20,
        border_size      = 2,
        layout           = "master",
        column_width     = 0.5,
        follow_focus     = true,
        fullscreen_on_one_column = true,
    },
    master = {
        orientation = "left",
        mfact       = 0.65,
        new_status  = "slave",
        new_on_top  = false,
    },
    decoration = {
        rounding         = 10,
        active_opacity   = 1,
        inactive_opacity = 1,
        blur = {
            size     = 6,
            passes   = 2,
            vibrancy = 0.40,
            contrast = 0.95,
        },
    },
    input = {
        kb_layout  = "latam",
        numlock_by_default = true,
        repeat_delay       = 250,
        repeat_rate        = 35,
        touchpad = {
            natural_scroll       = false,
            disable_while_typing = true,
            scroll_factor        = 0.3,
        },
    },
    cursor = {
        theme = "Bibata-Modern-Classic",
        size  = 24,
    },
}

-- Load color scheme (prefer generated, fallback to default)
local ok, scheme = pcall(require, "scheme.generated")
if not ok then
    scheme = require("scheme.default")
end

CONFIG.color = {
    background      = scheme.background,
    surface         = scheme.surface,
    onSurface       = scheme.onSurface,
    onSurfaceVariant = scheme.onSurfaceVariant,
    scrim           = scheme.scrim,
    primary         = scheme.primary,
    inversePrimary  = scheme.inversePrimary,
    secondary       = scheme.secondary,
    outline         = scheme.outline,
    outlineVariant  = scheme.outlineVariant,
    error           = scheme.error,
    success         = scheme.success,
    warning         = scheme.warning,
}

-- Strip # prefix from hex color for rgb()/rgba() concatenation
function strip_hash(hex)
    if hex:sub(1, 1) == "#" then
        return hex:sub(2)
    end
    return hex
end
