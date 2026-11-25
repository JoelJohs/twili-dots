-- Input configuration: keyboard, touchpad, cursor
hl.config({
    input = {
        kb_layout          = CONFIG.input.kb_layout,
        follow_mouse       = 1,
        numlock_by_default = CONFIG.input.numlock_by_default,
        repeat_delay       = CONFIG.input.repeat_delay,
        repeat_rate        = CONFIG.input.repeat_rate,
        focus_on_close     = 1,

        touchpad = {
            natural_scroll       = CONFIG.input.touchpad.natural_scroll,
            disable_while_typing = CONFIG.input.touchpad.disable_while_typing,
            scroll_factor        = CONFIG.input.touchpad.scroll_factor,
        },
    },

    binds = {
        scroll_event_delay               = 0,
        hide_special_on_workspace_change = true,
    },

    cursor = {
        hotspot_padding = 1,
    },

    xwayland = {
        force_zero_scaling = true,
    },
})
