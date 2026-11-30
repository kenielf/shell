# shellcheck shell=bash
## Disables the readline bell
[ "${_KSCFG_SHELL}" = "bash" ] || return
bind 'set bell-style none'
