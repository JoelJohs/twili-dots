#!/usr/bin/env bash
# ============================================================
# Twili Screenshot Helper
# Supports:
#   screenshot.sh region  -> slurp + grim + wl-copy + notify
#   screenshot.sh full    -> grim + wl-copy + notify
# Prevents concurrent instances via atomic flock mutex.
# ============================================================

set -euo pipefail

# ── Singleton Mutex Lock ─────────────────────────────────────
# Prevent double execution if key is triggered twice or held
LOCK_FILE="/tmp/twili_screenshot.lock"
exec 200>"$LOCK_FILE"
if ! flock -n 200; then
    exit 0
fi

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
elif [ "$MODE" = "full" ]; then
    grim "$FILEPATH"
    MSG="Pantalla completa guardada y copiada al portapapeles"
else
    echo "Uso: $0 [region|full]" >&2
    exit 1
fi

if [ -s "$FILEPATH" ]; then
    wl-copy < "$FILEPATH"
    notify-send -i camera "Captura de pantalla" "$MSG"
fi
