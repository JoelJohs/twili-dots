-- Window rules

-- Center floating native windows
hl.window_rule({ match = { float = true, xwayland = false }, center = true })

-- Float & center filepickers and system dialogs (prevents overlap with top bar)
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

-- Float dialogs
hl.window_rule({ match = { class = "yad|zenity|blueman-manager" }, tag = "+float" })
hl.window_rule({ match = { title = "Save As|Open File|Properties|File Upload" }, tag = "+float" })
hl.window_rule({ match = { tag = "float" }, float = true })

-- Sized floaters
hl.window_rule({ match = { class = "pavucontrol|blueman-manager" }, float = true, size = { 60, 70 } })
hl.window_rule({ match = { class = "nm-connection-editor|nmtui" },  float = true, size = { 60, 70 } })

-- Opaque apps (keep standard application windows 100% solid)
hl.window_rule({ match = { class = "steam|gamescope" },      opaque = true })
hl.window_rule({ match = { class = "^(firefox|thunar|org.kde.dolphin|google-chrome|chromium|brave-browser|vlc|mpv)$" }, opaque = true })

-- Liquid Crystal: Terminal calibrated translucency
hl.window_rule({ match = { class = "^(kitty)$" }, opacity = "0.88 0.80" })

-- Game optimizations
hl.window_rule({ match = { class = "steam" },     immediate = true })
hl.window_rule({ match = { class = "gamescope" },  immediate = true, idle_inhibit = "always" })

-- XWayland popups (ghost windows "win0", "win1")
hl.window_rule({ match = { xwayland = true, title = "win[0-9]+" }, tag = "+xwl_popup" })
hl.window_rule({
    match   = { xwayland = true, title = "", class = "", initial_title = "", initial_class = "" },
    tag     = "+xwl_popup",
})
hl.window_rule({ match = { tag = "xwl_popup" }, no_dim = true, no_shadow = true, no_blur = true, opaque = true, rounding = 10 })

-- Picture-in-Picture
hl.window_rule({ match = { title = "Picture(-| )in(-| )[Pp]icture" }, pin = true, float = true, keep_aspect_ratio = true, move = { 73, 72 }, size = { 25, 25 } })

-- Wine/Proton game tearing
hl.window_rule({ match = { title = ".*\\.exe" },      immediate = true })
hl.window_rule({ match = { title = ".*minecraft.*" }, immediate = true })
hl.window_rule({ match = { class = "^(steam_app).*" }, immediate = true })

-- Tiled windows no shadow
hl.window_rule({ match = { float = false }, no_shadow = true })

-- Bluetooth app
hl.window_rule({ match = { class = "^(blueberry\\.py)$" }, float = true })

-- Scratchpad routing
hl.window_rule({ match = { class = "kitty-scratchpad" }, workspace = "special" })

-- Workspace rules: larger gaps with single window
hl.workspace_rule({ workspace = "w[tv1]s[false]", gaps_out = 15 })
hl.workspace_rule({ workspace = "f[1]s[false]", gaps_out = 15 })
