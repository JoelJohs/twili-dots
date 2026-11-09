-- Window rules for filepickers, dialogs and desktop portals
-- Centering and size constraints prevent overlapping with the top bar

windowrulev2 = "float, title:^(Guardar.*|Abrir.*|Open.*|Save.*|Confirm.*|Choose.*|File Upload.*)$"
windowrulev2 = "center, title:^(Guardar.*|Abrir.*|Open.*|Save.*|Confirm.*|Choose.*|File Upload.*)$"
windowrulev2 = "maxsize 960 640, title:^(Guardar.*|Abrir.*|Open.*|Save.*)$"

windowrulev2 = "float, class:^(xdg-desktop-portal-.*|org.kde.kdialog.*|file-roller.*)$"
windowrulev2 = "center, class:^(xdg-desktop-portal-.*|org.kde.kdialog.*|file-roller.*)$"
windowrulev2 = "maxsize 960 640, class:^(xdg-desktop-portal-.*)$"

-- Native Lua API rules for Hyprland
if hl and hl.window_rule then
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
end
