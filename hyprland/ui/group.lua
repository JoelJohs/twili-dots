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
            gradient_rounding   = 10,
            gradient_round_only_edges = false,
            indicator_height    = 0,
            gaps_in             = 4,
            gaps_out            = 4,
            height              = 20,
            text_color          = "rgb(" .. strip_hash(CONFIG.color.onSurface) .. ")",
            col = {
                active          = c(CONFIG.color.surface),
                inactive        = c(CONFIG.color.background),
                locked_active   = c(CONFIG.color.surface),
                locked_inactive = c(CONFIG.color.background),
            },
        },
    },
})
