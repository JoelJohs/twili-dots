#!/usr/bin/env bash
# ============================================================
# Twili Brightness Controller (Battery-Aware & AC-Reactive)
# - AC Power: Automatically jumps to 100% on connect, allows up to 100%.
# - Battery: Automatically drops to 50% on disconnect, capped at 50% max.
# - Reports new brightness to Quickshell OSD via IPC.
# - Subcommands:
#     up [step]   - Increase brightness respecting power limits
#     down [step] - Decrease brightness
#     check       - Enforce power limit on current brightness
#     sync        - Set to 100% (AC) or 50% (Battery)
#     watch       - Event-driven listener on kernel power_supply uevents
# ============================================================
set -euo pipefail

action="${1:-check}"
step="${2:-5}"

get_ac_state() {
    for f in /sys/class/power_supply/AC*/online; do
        if [[ -f "$f" ]] && [[ "$(< "$f")" == "1" ]]; then
            echo 1
            return
        fi
    done
    echo 0
}

is_ac=$(get_ac_state)

max_allowed=100
if [[ "$is_ac" -eq 0 ]]; then
    max_allowed=50
fi

# Get current brightness percentage (integer)
cur_pct=$(brightnessctl -m 2>/dev/null | cut -d, -f4 | tr -d '%' || echo "50")
if [[ -z "$cur_pct" ]]; then
    cur_pct=50
fi

notify_quickshell() {
    local val="$1"
    quickshell ipc call quickcontrol showBrightness "$val" 2>/dev/null \
        || quickshell -p "${XDG_CONFIG_HOME:-$HOME/.config}/quickshell" ipc call quickcontrol showBrightness "$val" 2>/dev/null \
        || true
}

case "$action" in
    up)
        target=$((cur_pct + step))
        if [[ "$target" -gt "$max_allowed" ]]; then
            target="$max_allowed"
        fi
        new_val=$(brightnessctl -m set "${target}%" 2>/dev/null | cut -d, -f4 | tr -d '%' || echo "$target")
        notify_quickshell "$new_val"
        ;;
    down)
        target=$((cur_pct - step))
        if [[ "$target" -gt "$max_allowed" ]]; then
            target="$max_allowed"
        fi
        if [[ "$target" -lt 1 ]]; then
            target=1
        fi
        new_val=$(brightnessctl -m set "${target}%" 2>/dev/null | cut -d, -f4 | tr -d '%' || echo "$target")
        notify_quickshell "$new_val"
        ;;
    sync)
        if [[ "$is_ac" -eq 1 ]]; then
            brightnessctl -m set 100% >/dev/null 2>&1 || true
        else
            brightnessctl -m set 50% >/dev/null 2>&1 || true
        fi
        ;;
    check)
        if [[ "$cur_pct" -gt "$max_allowed" ]]; then
            brightnessctl -m set "${max_allowed}%" >/dev/null 2>&1 || true
        fi
        ;;
    watch)
        # Transiciones de energía gestionadas de forma nativa por twili guard en Rust (cero forks)
        exit 0
        ;;
    *)
        echo "Uso: $0 {up [step]|down [step]|check|sync|watch}" >&2
        exit 1
        ;;
esac
