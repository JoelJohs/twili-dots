-- Window rules for Twili (consolidated)

-- Disable window blur globally by default (Vega 3 GPU budget; re-enabled only on kitty)
hl.window_rule({ match = { class = ".*" }, no_blur = true })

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
    match = { class = "^(xdg-desktop-portal-.*|org\\.freedesktop\\.impl\\.portal\\.desktop\\.kde|org\\.kde\\.kdialog.*|file-roller.*)$" },
    float = true,
    center = true,
    max_size = { 960, 640 },
})

-- Float dialogs & quick image/capture tools
hl.window_rule({ match = { class = "yad|zenity|blueman-manager" }, tag = "+float" })
hl.window_rule({ match = { title = "Save As|Open File|Properties|File Upload" }, tag = "+float" })
hl.window_rule({ match = { tag = "float" }, float = true })
hl.window_rule({ match = { class = "^(imv|swappy)$" }, float = true, opaque = true })

-- Sized floaters
hl.window_rule({ match = { class = "pavucontrol|org\\.pulseaudio\\.pavucontrol|blueman-manager" }, float = true, center = true, size = "(monitor_w*0.6) (monitor_h*0.7)" })
hl.window_rule({ match = { class = "nm-connection-editor|nmtui" },  float = true, center = true, size = "(monitor_w*0.6) (monitor_h*0.7)" })

-- Bluetooth app
hl.window_rule({ match = { class = "^(blueberry\\.py)$" }, float = true })

-- Scratchpad routing & geometry
hl.window_rule({
    match = { class = "^(kitty-scratchpad)$" },
    float = true,
    center = true,
    size = { 1020, 640 },
    workspace = "special",
})

-- Opaque apps (keep standard application windows 100% solid)
hl.window_rule({ match = { class = "steam|gamescope" }, opaque = true })
hl.window_rule({
    match = { class = "^(firefox|thunar|org\\.kde\\.dolphin|google-chrome|chromium|brave-browser|vlc|mpv)$" },
    opaque = true,
})

-- Liquid Crystal: Terminal calibrated translucency
hl.window_rule({ match = { class = "^(kitty)$" }, opacity = "0.88 0.80", no_blur = false })
-- Liquid Crystal: Zen Browser per-surface alpha (opacity stays 1.0 so videos/media remain solid)
hl.window_rule({ match = { class = "^(zen|zen-alpha|zen-beta)$" }, no_blur = false })

-- XWayland popups (ghost windows "win0", "win1")
hl.window_rule({ match = { xwayland = true, title = "win[0-9]+" }, tag = "+xwl_popup" })
hl.window_rule({
    match = { xwayland = true, title = "", class = "", initial_title = "", initial_class = "" },
    tag   = "+xwl_popup",
})
hl.window_rule({
    match     = { tag = "xwl_popup" },
    no_dim    = true,
    no_shadow = true,
    no_blur   = true,
    opaque    = true,
    rounding  = math.min(10, CONFIG.decoration.rounding),
})

-- Picture-in-Picture
hl.window_rule({
    match             = { title = "Picture(-| )in(-| )[Pp]icture" },
    pin               = true,
    float             = true,
    keep_aspect_ratio = true,
    move              = "(monitor_w*0.98-window_w) (monitor_h*0.97-window_h)",
    size              = "(monitor_w*0.25) (monitor_h*0.25)",
})

-- Tiled windows no shadow
hl.window_rule({ match = { float = false }, no_shadow = true })

-- Gaming & Emulation (tear-free, low-latency, idle-inhibited fullscreen)
hl.window_rule({ match = { class = "steam" }, immediate = true })
hl.window_rule({ match = { class = "^(gamescope)$" }, immediate = true, idle_inhibit = "always" })
hl.window_rule({ match = { class = "^(steam_app_.*)$" }, immediate = true })
hl.window_rule({ match = { xwayland = true, title = ".*\\.exe" }, immediate = true })
hl.window_rule({ match = { title = ".*minecraft.*" }, immediate = true })
hl.window_rule({ match = { class = "^(retroarch)$" }, immediate = true, idle_inhibit = "fullscreen" })
hl.window_rule({ match = { class = "^(mgba-qt)$" }, idle_inhibit = "fullscreen" })
