-- Window decorations: rounding, opacity, shadow, blur
hl.config({
    decoration = {
        rounding         = CONFIG.decoration.rounding,
        rounding_power   = 2.5,
        active_opacity   = CONFIG.decoration.active_opacity,
        inactive_opacity = CONFIG.decoration.inactive_opacity,

        shadow = {
            enabled        = true,
            range          = 18,
            render_power   = 3,
            color          = "rgba(" .. strip_hash(CONFIG.color.scrim or CONFIG.color.background) .. "48)",
            color_inactive = "rgba(" .. strip_hash(CONFIG.color.scrim or CONFIG.color.background) .. "24)",
        },

        blur = {
            enabled           = true,
            size              = CONFIG.decoration.blur.size,
            passes            = CONFIG.decoration.blur.passes,
            vibrancy          = CONFIG.decoration.blur.vibrancy or 0.40,
            contrast          = CONFIG.decoration.blur.contrast or 0.95,
            ignore_opacity            = true,
            new_optimizations         = true,
            popups                    = false,
            input_methods             = true,
            input_methods_ignorealpha = 0.8,
            xray                      = true,
        },
    },
})
