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
    quickshell ipc call osd showBrightness "$val" 2>/dev/null \
        || quickshell -p "$HOME/Twili/src/quickshell/files" ipc call osd showBrightness "$val" 2>/dev/null \
        || true
    quickshell ipc call quickcontrol showBrightness "$val" 2>/dev/null \
        || quickshell -p "$HOME/Twili/src/quickshell/files" ipc call quickcontrol showBrightness "$val" 2>/dev/null \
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
            new_val=$(brightnessctl -m set 100% 2>/dev/null | cut -d, -f4 | tr -d '%' || echo "100")
        else
            new_val=$(brightnessctl -m set 50% 2>/dev/null | cut -d, -f4 | tr -d '%' || echo "50")
        fi
        notify_quickshell "$new_val"
        ;;
    check)
        if [[ "$cur_pct" -gt "$max_allowed" ]]; then
            new_val=$(brightnessctl -m set "${max_allowed}%" 2>/dev/null | cut -d, -f4 | tr -d '%' || echo "$max_allowed")
            notify_quickshell "$new_val"
        fi
        ;;
    watch)
        last_ac=-1
        # Block on kernel uevents for power_supply without polling
        udevadm monitor --kernel --subsystem-match=power_supply 2>/dev/null | while read -r line; do
            # Skip banner headers
            if [[ "$line" =~ ^monitor || "$line" =~ ^KERNEL\ - || -z "$line" ]]; then
                if [[ "$last_ac" -ne -1 ]]; then
                    continue
                fi
            fi

            current_ac=$(get_ac_state)
            if [[ "$current_ac" -ne "$last_ac" ]]; then
                last_ac="$current_ac"
                if [[ "$current_ac" -eq 1 ]]; then
                    val=$(brightnessctl -m set 100% 2>/dev/null | cut -d, -f4 | tr -d '%' || echo "100")
                else
                    val=$(brightnessctl -m set 50% 2>/dev/null | cut -d, -f4 | tr -d '%' || echo "50")
                fi
                notify_quickshell "$val"
            fi
        done
        ;;
    *)
        echo "Uso: $0 {up [step]|down [step]|check|sync|watch}" >&2
        exit 1
        ;;
esac
