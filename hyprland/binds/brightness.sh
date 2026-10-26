#!/usr/bin/env bash
# ============================================================
# Twili Brightness Controller (Battery-Aware)
# - Battery: Capped at 50% max, drops to 50% if currently higher.
# - AC Power: Allows up to 100%.
# - Reports new brightness to Quickshell OSD via IPC.
# ============================================================
set -euo pipefail

action="${1:-check}" # "up", "down", or "check"
step="${2:-5}"

# Detect AC online (1 = AC plugged, 0 = battery)
is_ac=0
for f in /sys/class/power_supply/AC*/online; do
    if [[ -f "$f" ]] && [[ "$(< "$f")" == "1" ]]; then
        is_ac=1
        break
    fi
done

max_allowed=100
if [[ "$is_ac" -eq 0 ]]; then
    max_allowed=50
fi

# Get current brightness percentage (integer)
cur_pct=$(brightnessctl -m 2>/dev/null | cut -d, -f4 | tr -d '%' || echo "50")
if [[ -z "$cur_pct" ]]; then
    cur_pct=50
fi

if [[ "$action" == "up" ]]; then
    target=$((cur_pct + step))
    if [[ "$target" -gt "$max_allowed" ]]; then
        target="$max_allowed"
    fi
    new_val=$(brightnessctl -m set "${target}%" 2>/dev/null | cut -d, -f4 | tr -d '%' || echo "$target")
elif [[ "$action" == "down" ]]; then
    target=$((cur_pct - step))
    if [[ "$target" -gt "$max_allowed" ]]; then
        target="$max_allowed"
    fi
    if [[ "$target" -lt 1 ]]; then
        target=1
    fi
    new_val=$(brightnessctl -m set "${target}%" 2>/dev/null | cut -d, -f4 | tr -d '%' || echo "$target")
else # "check"
    if [[ "$cur_pct" -gt "$max_allowed" ]]; then
        new_val=$(brightnessctl -m set "${max_allowed}%" 2>/dev/null | cut -d, -f4 | tr -d '%' || echo "$max_allowed")
    else
        new_val="$cur_pct"
    fi
fi

# Notify quickshell OSD if running
quickshell ipc call osd showBrightness "$new_val" 2>/dev/null || true
