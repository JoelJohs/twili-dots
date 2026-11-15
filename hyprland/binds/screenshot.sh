#!/usr/bin/env bash
# ============================================================
# Twili Unified Capture, OCR & Recording Helper
# Supports:
#   screenshot.sh region                 -> slurp + grim + wl-copy + notify
#   screenshot.sh area-review            -> slurp + grim (/tmp) + swappy (edit/save/copy)
#   screenshot.sh window                 -> hyprctl activewindow + grim + wl-copy + notify
#   screenshot.sh full | screen          -> focused monitor grim + wl-copy + notify
#   screenshot.sh ocr                    -> slurp + grim + tesseract + wl-copy + notify
#   screenshot.sh record-region [--audio]-> slurp + wf-recorder (background + state JSON)
#   screenshot.sh record-screen [--audio]-> focused monitor wf-recorder (background + state JSON)
#   screenshot.sh stop                   -> SIGINT active wf-recorder + cleanup state JSON
# ============================================================

set -euo pipefail

MODE="${1:-region}"
AUDIO_FLAG="${2:-}"
RUNTIME_DIR="${XDG_RUNTIME_DIR:-/tmp}"
STATE_FILE="${RUNTIME_DIR}/twili_recording.json"

focused_monitor() {
    if command -v hyprctl >/dev/null 2>&1 && command -v jq >/dev/null 2>&1; then
        hyprctl monitors -j 2>/dev/null | jq -r '.[] | select(.focused == true) | .name' | head -n1
    fi
}

stop_recording() {
    local pid=""
    if [ -f "$STATE_FILE" ] && command -v jq >/dev/null 2>&1; then
        pid="$(jq -r '.pid // empty' "$STATE_FILE" 2>/dev/null || true)"
    fi

    if [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null; then
        kill -INT "$pid" 2>/dev/null || true
    else
        pkill -INT -x wf-recorder 2>/dev/null || true
    fi

    rm -f "$STATE_FILE"
    notify-send -a "Twili Notify" -i camera-video "Grabación detenida" "El video se guardó en ~/Videos/Recordings/"
}

if [ "$MODE" = "stop" ]; then
    stop_recording
    exit 0
fi

# ── Screen Recording (wf-recorder) ───────────────────────────
if [ "$MODE" = "record-region" ] || [ "$MODE" = "record-screen" ]; then
    if ! command -v wf-recorder >/dev/null 2>&1; then
        notify-send -a "Twili Notify" -u normal -i dialog-warning "Grabación no disponible" "wf-recorder no está instalado en el sistema."
        exit 1
    fi

    if [ -f "$STATE_FILE" ] || pgrep -x wf-recorder >/dev/null 2>&1; then
        stop_recording
        exit 0
    fi

    GEOM=""
    if [ "$MODE" = "record-region" ]; then
        if pgrep -x slurp >/dev/null 2>&1; then
            exit 0
        fi
        GEOM="$(slurp 2>/dev/null || true)"
        if [ -z "$GEOM" ]; then
            exit 0
        fi
    fi

    REC_DIR="${XDG_VIDEOS_DIR:-$HOME/Videos}/Recordings"
    mkdir -p "$REC_DIR"
    OUTFILE="${REC_DIR}/$(date +%Y-%m-%d_%H-%M-%S).mp4"

    REC_ARGS=(-f "$OUTFILE")
    if [ -n "$GEOM" ]; then
        REC_ARGS+=(-g "$GEOM")
    else
        MON="$(focused_monitor || true)"
        if [ -n "$MON" ]; then
            REC_ARGS+=(-o "$MON")
        fi
    fi

    if [ "$AUDIO_FLAG" = "--audio" ] && command -v pactl >/dev/null 2>&1; then
        SINK="$(pactl get-default-sink 2>/dev/null || true)"
        if [ -n "$SINK" ]; then
            REC_ARGS+=("--audio=${SINK}.monitor")
        fi
    fi

    wf-recorder "${REC_ARGS[@]}" >/dev/null 2>&1 &
    REC_PID=$!
    STARTED_AT="$(date +%s)"

    printf '{"recording":true,"pid":%s,"startedAt":%s,"mode":"%s","file":"%s"}\n' \
        "$REC_PID" "$STARTED_AT" "$MODE" "$OUTFILE" > "$STATE_FILE"

    # Clean up state file automatically if wf-recorder exits externally
    (
        wait "$REC_PID" 2>/dev/null || true
        rm -f "$STATE_FILE"
    ) >/dev/null 2>&1 &

    notify-send -a "Twili Notify" -i camera-video "Grabando pantalla" "Usa la píldora de la barra superior para detener."
    exit 0
fi

# ── Singleton Mutex Lock for Screenshots & OCR ───────────────
LOCKFILE="${RUNTIME_DIR}/twili_screenshot.lock"
exec 200>"$LOCKFILE"
flock -n 200 || exit 0
trap 'rm -f "$LOCKFILE"' EXIT INT TERM

if { [ "$MODE" = "region" ] || [ "$MODE" = "area-review" ] || [ "$MODE" = "ocr" ]; } && pgrep -x slurp >/dev/null 2>&1; then
    exit 0
fi

# ── Area Review / Annotation (Caelestia-style swappy) ────────
if [ "$MODE" = "area-review" ]; then
    GEOM="$(slurp 2>/dev/null || true)"
    if [ -z "$GEOM" ]; then
        exit 0
    fi
    TMPFILE="$(mktemp --tmpdir twili_area_XXXXXX.png)"
    trap 'rm -f "$LOCKFILE" "$TMPFILE"' EXIT INT TERM
    grim -g "$GEOM" "$TMPFILE"
    if command -v swappy >/dev/null 2>&1; then
        swappy -f "$TMPFILE"
    else
        wl-copy < "$TMPFILE"
        notify-send -a "Twili Notify" -i camera "Captura de área" "Copiada al portapapeles (sin guardar). Instala swappy para editar/decidir guardar."
    fi
    exit 0
fi

# ── OCR Mode ─────────────────────────────────────────────────
if [ "$MODE" = "ocr" ]; then
    if ! command -v tesseract >/dev/null 2>&1; then
        notify-send -a "Twili Notify" -u normal -i dialog-warning "OCR no disponible" "tesseract no está instalado en el sistema."
        exit 1
    fi

    GEOM="$(slurp 2>/dev/null || true)"
    if [ -z "$GEOM" ]; then
        exit 0
    fi

    LANGS="eng"
    if tesseract --list-langs 2>/dev/null | grep -qx "spa"; then
        LANGS="spa+eng"
    fi

    TEXT="$(grim -g "$GEOM" - | tesseract - - -l "$LANGS" 2>/dev/null | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' || true)"
    if [ -n "$TEXT" ]; then
        printf '%s' "$TEXT" | wl-copy
        PREVIEW="${TEXT:0:120}"
        notify-send -a "Twili Notify" -i accessories-text-editor "Texto OCR copiado" "$PREVIEW"
    else
        notify-send -a "Twili Notify" -i dialog-information "OCR" "No se detectó texto en el área seleccionada."
    fi
    exit 0
fi

# ── Screenshot Modes ─────────────────────────────────────────
TARGET_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
mkdir -p "$TARGET_DIR"

TIMESTAMP="$(date +%Y-%m-%d_%H-%M-%S)"
FILEPATH="${TARGET_DIR}/${TIMESTAMP}.png"

if [ "$MODE" = "region" ]; then
    GEOM="$(slurp 2>/dev/null || true)"
    if [ -z "$GEOM" ]; then
        exit 0
    fi
    grim -g "$GEOM" "$FILEPATH"
    MSG="Área guardada y copiada al portapapeles"
elif [ "$MODE" = "window" ]; then
    WINDOW_GEOM="$(hyprctl -j activewindow 2>/dev/null | jq -r 'select(.at and .size) | "\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"' 2>/dev/null || true)"
    if [ -n "$WINDOW_GEOM" ]; then
        grim -g "$WINDOW_GEOM" "$FILEPATH"
        MSG="Ventana guardada y copiada al portapapeles"
    else
        GEOM="$(slurp 2>/dev/null || true)"
        if [ -z "$GEOM" ]; then
            exit 0
        fi
        grim -g "$GEOM" "$FILEPATH"
        MSG="Copiada al portapapeles"
    fi
elif [ "$MODE" = "full" ] || [ "$MODE" = "screen" ]; then
    MON="$(focused_monitor || true)"
    if [ -n "$MON" ]; then
        grim -o "$MON" "$FILEPATH"
    else
        grim "$FILEPATH"
    fi
    MSG="Pantalla guardada y copiada al portapapeles"
else
    echo "Uso: $0 [region|window|full|screen|ocr|record-region|record-screen|stop]" >&2
    exit 1
fi

if [ -s "$FILEPATH" ]; then
    wl-copy < "$FILEPATH"
    notify-send -a "Twili Notify" -i camera "Captura de pantalla" "$MSG"
fi
