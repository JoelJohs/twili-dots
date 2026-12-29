# Twili — Presentación inicial en Kitty (39.6)
# Solo en Kitty interactivo, primera shell, >= 80x20, fuera de SSH y sin shells anidadas.
if status is-interactive
    and set -q KITTY_WINDOW_ID
    and not set -q SSH_CONNECTION
    and not set -q SSH_TTY
    and not set -q TWILI_FASTFETCH_SHOWN
    and test "$COLUMNS" -ge 80
    and test "$LINES" -ge 20
    and type -q fastfetch
    set -gx TWILI_FASTFETCH_SHOWN 1
    fastfetch
end
