-- Environment variables
-- Prevent XWayland/Vulkan games from freezing when moved across workspaces or off-screen
hl.env("vk_xwayland_wait_ready", "false")

-- Autostart applications
-- Each daemon is classified and launched only once.
-- Services managed by systemd (twili-*) and Twili Settings (hypridle) are NOT started here.
hl.on("hyprland.start", function()
    -- Bluetooth media keys forwarding
    hl.exec_cmd("mpris-proxy")

    -- Polkit authentication agent is provided natively by Twili Shell (Quickshell.Services.Polkit).
    -- polkit-kde-agent stays installed in packages.toml as a fallback.

    -- Clipboard history daemon
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Cursor theme (Hyprland + GTK)
    hl.exec_cmd("hyprctl setcursor " .. CONFIG.cursor.theme .. " " .. CONFIG.cursor.size)
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme '" .. CONFIG.cursor.theme .. "'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-size " .. CONFIG.cursor.size)
end)
