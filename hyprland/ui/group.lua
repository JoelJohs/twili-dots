-- Tabbed group styling
local function c(hex) return "rgba(" .. strip_hash(hex) .. "ff)" end

hl.config({
    group = {
        col = {
            border_active          = c(CONFIG.color.primary),
            border_inactive        = c(CONFIG.color.outline),
            border_locked_active   = c(CONFIG.color.secondary),
            border_locked_inactive = c(CONFIG.color.outlineVariant),
        },
        groupbar = {
            enabled     = true,
            font_family = "FiraCode Nerd Font Mono",
            font_size   = 10,
            gradients           = true,
            gradient_rounding   = 5,
            height              = 25,
            text_color          = "rgb(" .. strip_hash(CONFIG.color.onSurface) .. ")",
            col = {
                active          = "rgba(" .. strip_hash(CONFIG.color.primary) .. "d4)",
                inactive        = "rgba(" .. strip_hash(CONFIG.color.outline) .. "d4)",
                locked_active   = "rgba(" .. strip_hash(CONFIG.color.primary) .. "d4)",
                locked_inactive = "rgba(" .. strip_hash(CONFIG.color.secondary) .. "d4)",
            },
        },
    },
})
