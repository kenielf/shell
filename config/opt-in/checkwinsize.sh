# shellcheck shell=bash
## Updates LINES and COLUMNS after every command (enabled by default in bash 5+)
[ "${_KSCFG_SHELL}" = "bash" ] || return
shopt -s checkwinsize
