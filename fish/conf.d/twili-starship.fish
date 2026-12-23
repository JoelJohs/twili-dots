if status is-interactive; and test "$TERM" != linux; and type -q starship
    starship init fish | source
end
