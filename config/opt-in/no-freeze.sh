# shellcheck shell=sh
## Disables terminal freezing with C-s (and unfreezing with C-q)
[ -t 0 ] && stty -ixon
