-- Autostart applications
-- Each daemon is classified and launched only once.
-- Services managed by systemd (hypridle, skwd-daemon, quickshell) are NOT started here.
hl.on("hyprland.start", function()
    -- Bluetooth media keys forwarding
    hl.exec_cmd("mpris-proxy")

    -- Cursor theme (Hyprland + GTK)
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Classic 24")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-Classic'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-size 24")
end)
