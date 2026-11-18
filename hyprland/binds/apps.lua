-- Application binds (UWSM app launching)
-- SUPER + RETURN → Terminal
hl.bind(
    CONFIG.keys.mainMod .. " + RETURN",
    hl.dsp.exec_cmd("uwsm app -- " .. CONFIG.programs.terminal)
)

-- SUPER + B → Browser
hl.bind(
    CONFIG.keys.mainMod .. " + B",
    hl.dsp.exec_cmd("uwsm app -- " .. CONFIG.programs.browser)
)

-- SUPER + C → Code editor (VS Code)
hl.bind(
    CONFIG.keys.mainMod .. " + C",
    hl.dsp.exec_cmd("uwsm app -- " .. (CONFIG.programs.editor or "code"))
)

-- SUPER + E → File manager (Dolphin)
hl.bind(
    CONFIG.keys.mainMod .. " + E",
    hl.dsp.exec_cmd("uwsm app -- " .. CONFIG.programs.fileManager)
)

-- SUPER + SHIFT + E → Secondary file manager (Thunar)
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + E",
    hl.dsp.exec_cmd("uwsm app -- " .. CONFIG.programs.fileManagerSecondary)
)

-- SUPER + W → Wallpaper drawer toggle (Quickshell)
hl.bind(
    CONFIG.keys.mainMod .. " + W",
    hl.dsp.exec_cmd("quickshell ipc call wallpapers toggle")
)

-- SUPER + Space → Application launcher (Quickshell)
hl.bind(
    CONFIG.keys.mainMod .. " + Space",
    hl.dsp.exec_cmd("quickshell ipc call launcher toggle")
)

-- SUPER + N → Quick settings / Control center (Quickshell)
hl.bind(
    CONFIG.keys.mainMod .. " + N",
    hl.dsp.exec_cmd("quickshell ipc call quicksettings toggle")
)

-- SUPER + I → Desktop settings window (Quickshell)
hl.bind(
    CONFIG.keys.mainMod .. " + I",
    hl.dsp.exec_cmd("quickshell ipc call settings toggle")
)

-- SUPER + V → Clipboard history (Quickshell)
hl.bind(
    CONFIG.keys.mainMod .. " + V",
    hl.dsp.exec_cmd("quickshell ipc call clipboard toggle")
)

-- SUPER + X → Powermenu / Session modal (Quickshell)
hl.bind(
    CONFIG.keys.mainMod .. " + X",
    hl.dsp.exec_cmd("quickshell ipc call session toggle")
)

-- SUPER + G → 1-Click Gamer Mode toggle (Twili)
hl.bind(
    CONFIG.keys.mainMod .. " + G",
    hl.dsp.exec_cmd("twili gamer toggle")
)

-- SUPER + / (or F1) → Keybinds Explorer in Dashboard Bento (Quickshell)
hl.bind(
    CONFIG.keys.mainMod .. " + slash",
    hl.dsp.exec_cmd("quickshell ipc call dashboard openKeybinds")
)

hl.bind(
    CONFIG.keys.mainMod .. " + F1",
    hl.dsp.exec_cmd("quickshell ipc call dashboard openKeybinds")
)

-- SUPER + SHIFT + F → Toggle Focus Mode (auto-hide top bar)
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + F",
    hl.dsp.exec_cmd("quickshell ipc call focus toggle")
)

-- SUPER + TAB → Grid Exposé / Overview Espacial
hl.bind(
    CONFIG.keys.mainMod .. " + TAB",
    hl.dsp.exec_cmd("quickshell ipc call overview toggle")
)

-- SUPER + P / XF86Display → Selector Multi-Monitor
hl.bind(
    CONFIG.keys.mainMod .. " + P",
    hl.dsp.exec_cmd("quickshell ipc call display toggle")
)

hl.bind(
    "XF86Display",
    hl.dsp.exec_cmd("quickshell ipc call display toggle")
)

-- ALT + Print / SUPER + SHIFT + S → Captura de área directa + editor/guardar/copiar (swappy)
hl.bind(
    "ALT + Print",
    hl.dsp.exec_cmd("~/.config/hypr/binds/screenshot.sh area-review")
)

hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + S",
    hl.dsp.exec_cmd("~/.config/hypr/binds/screenshot.sh area-review")
)

-- SUPER + Print → Modal unificado de Captura, OCR y Grabación
hl.bind(
    CONFIG.keys.mainMod .. " + Print",
    hl.dsp.exec_cmd("quickshell ipc call capture toggle")
)

-- SUPER + ALT + R → Grabación de región con audio (toggle)
hl.bind(
    CONFIG.keys.mainMod .. " + ALT + R",
    hl.dsp.exec_cmd("twili record -r -s")
)

-- SUPER + SHIFT + W → Wallpaper aleatorio (>=80% resolución del monitor)
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + W",
    hl.dsp.exec_cmd("twili wallpaper set -r")
)

-- SUPER + ALT + T → Esquema de color aleatorio
hl.bind(
    CONFIG.keys.mainMod .. " + ALT + T",
    hl.dsp.exec_cmd("twili scheme set -r")
)
