if status is-interactive; and test "$TERM" != linux; and type -q starship
    set -g fish_greeting
    set -q LS_COLORS; or set -gx LS_COLORS "ow=01;34:tw=01;34" # sin fondo verde ilegible
    starship init fish | source
    enable_transience # los prompts ya usados se quedan en un ❯
end
