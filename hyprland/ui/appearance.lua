-- General appearance: gaps, borders, layout, misc
hl.config({
    general = {
        gaps_in         = CONFIG.layout.gaps_in,
        gaps_out        = CONFIG.layout.gaps_out,
        gaps_workspaces = CONFIG.layout.gaps_workspaces,
        border_size       = CONFIG.layout.border_size,
        layout            = CONFIG.layout.layout,
        no_focus_fallback = true,
        allow_tearing     = true, -- Required for `immediate = true` game window rules

        col = {
            active_border   = { colors = { "rgba(" .. strip_hash(CONFIG.color.primary) .. "e6)", "rgba(" .. strip_hash(CONFIG.color.secondary or CONFIG.color.primary) .. "cc)" }, angle = 45 },
            inactive_border = "rgba(" .. strip_hash(CONFIG.color.outlineVariant or CONFIG.color.outline) .. "66)",
        },
    },

    dwindle = {
        preserve_split = true,
        smart_resizing = true,
    },

    master = {
        orientation     = CONFIG.master.orientation,
        new_status      = CONFIG.master.new_status,
        new_on_top      = CONFIG.master.new_on_top,
        mfact           = CONFIG.master.mfact,
    },

    scrolling = {
        fullscreen_on_one_column = CONFIG.layout.fullscreen_on_one_column,
        focus_fit_method         = 1,
        column_width             = CONFIG.layout.column_width,
        follow_focus             = CONFIG.layout.follow_focus,
    },

    misc = {
        disable_hyprland_logo        = true,
        disable_splash_rendering     = true,
        force_default_wallpaper      = 0,
        animate_manual_resizes       = false,
        animate_mouse_windowdragging = false,
        on_focus_under_fullscreen    = 2,
        exit_window_retains_fullscreen = true,
        allow_session_lock_restore   = true,
        middle_click_paste           = false,
        focus_on_activate            = true,
        session_lock_xray            = true,
        mouse_move_enables_dpms      = true,
        key_press_enables_dpms       = true,
        background_color             = "rgb(" .. strip_hash(CONFIG.color.background) .. ")",
    },
})
