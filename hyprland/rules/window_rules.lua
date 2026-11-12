-- Window rules for filepickers, dialogs and desktop portals
-- Centering and size constraints prevent overlapping with the top bar

windowrulev2 = "float, class:^(kitty-scratchpad)$"
windowrulev2 = "center, class:^(kitty-scratchpad)$"
windowrulev2 = "size 1020 640, class:^(kitty-scratchpad)$"

windowrulev2 = "float, title:^(Guardar.*|Abrir.*|Open.*|Save.*|Confirm.*|Choose.*|File Upload.*)$"
windowrulev2 = "center, title:^(Guardar.*|Abrir.*|Open.*|Save.*|Confirm.*|Choose.*|File Upload.*)$"
windowrulev2 = "maxsize 960 640, title:^(Guardar.*|Abrir.*|Open.*|Save.*)$"

windowrulev2 = "float, class:^(xdg-desktop-portal-.*|org.kde.kdialog.*|file-roller.*)$"
windowrulev2 = "center, class:^(xdg-desktop-portal-.*|org.kde.kdialog.*|file-roller.*)$"
windowrulev2 = "maxsize 960 640, class:^(xdg-desktop-portal-.*)$"

-- Gaming & Emulation (Tear-free, low-latency, and idle-inhibited fullscreen)
windowrulev2 = "immediate, class:^(gamescope)$"
windowrulev2 = "immediate, class:^(steam_app_.*)$"
windowrulev2 = "immediate, class:^(retroarch)$"
windowrulev2 = "idleinhibit fullscreen, class:^(retroarch)$"
windowrulev2 = "idleinhibit fullscreen, class:^(mgba-qt)$"

-- Native Lua API rules for Hyprland
if hl and hl.window_rule then
    hl.window_rule({
        match = { class = "^(kitty-scratchpad)$" },
        float = true,
        center = true,
        size = { 1020, 640 },
    })

    hl.window_rule({
        match = { title = "^(Guardar.*|Abrir.*|Open.*|Save.*|Confirm.*|Choose.*|File Upload.*)$" },
        float = true,
        center = true,
        max_size = { 960, 640 },
    })

    hl.window_rule({
        match = { class = "^(xdg-desktop-portal-.*|org.kde.kdialog.*|file-roller.*)$" },
        float = true,
        center = true,
        max_size = { 960, 640 },
    })

    hl.window_rule({
        match = { class = "^(gamescope)$" },
        immediate = true,
    })

    hl.window_rule({
        match = { class = "^(steam_app_.*)$" },
        immediate = true,
    })

    hl.window_rule({
        match = { class = "^(retroarch)$" },
        immediate = true,
        idle_inhibit = "fullscreen",
    })

    hl.window_rule({
        match = { class = "^(mgba-qt)$" },
        idle_inhibit = "fullscreen",
    })
end
