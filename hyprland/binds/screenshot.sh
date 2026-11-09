#!/usr/bin/env bash
# ============================================================
# Twili Screenshot Helper
# Supports:
#   screenshot.sh region  -> slurp + grim + wl-copy + notify
#   screenshot.sh window  -> hyprctl activewindow + grim + wl-copy + notify
#   screenshot.sh full    -> grim + wl-copy + notify
# Prevents concurrent instances via atomic flock mutex.
# ============================================================

set -euo pipefail

# ── Singleton Mutex Lock ─────────────────────────────────────
# Prevent double execution if key is triggered twice or held
LOCKFILE="/tmp/twili_screenshot.lock"
exec 200>"$LOCKFILE"
flock -n 200 || exit 0
trap 'rm -f "$LOCKFILE"' EXIT INT TERM

MODE="${1:-region}"

if [ "$MODE" = "region" ] && pgrep -x slurp >/dev/null 2>&1; then
    exit 0
fi

TARGET_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
mkdir -p "$TARGET_DIR"

TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
FILENAME="Screenshot_${TIMESTAMP}.png"
FILEPATH="${TARGET_DIR}/${FILENAME}"

if [ "$MODE" = "region" ]; then
    GEOM="$(slurp 2>/dev/null || true)"
    if [ -z "$GEOM" ]; then
        # Cancelado por el usuario (Escape o clic secundario)
        exit 0
    fi
    grim -g "$GEOM" "$FILEPATH"
    MSG="Área guardada y copiada al portapapeles"
elif [ "$MODE" = "window" ]; then
    WINDOW_GEOM="$(hyprctl -j activewindow 2>/dev/null | python3 -c 'import sys, json; d=json.load(sys.stdin); print(f"{d[\"at\"][0]},{d[\"at\"][1]} {d[\"size\"][0]}x{d[\"size\"][1]}")' 2>/dev/null || true)"
    if [ -n "$WINDOW_GEOM" ]; then
        grim -g "$WINDOW_GEOM" "$FILEPATH"
        MSG="Ventana guardada y copiada al portapapeles"
    else
        GEOM="$(slurp 2>/dev/null || true)"
        if [ -z "$GEOM" ]; then
            exit 0
        fi
        grim -g "$GEOM" "$FILEPATH"
        MSG="Área guardada y copiada al portapapeles"
    fi
elif [ "$MODE" = "full" ]; then
    grim "$FILEPATH"
    MSG="Pantalla completa guardada y copiada al portapapeles"
else
    echo "Uso: $0 [region|window|full]" >&2
    exit 1
fi

if [ -s "$FILEPATH" ]; then
    wl-copy < "$FILEPATH"
    notify-send -a "Twili Notify" -i camera "Captura de pantalla" "$MSG"
fi
