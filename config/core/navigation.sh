# shellcheck shell=sh
_kscfg_dependency_add "xclip zoxide tree eza vivid"

# Send working directory to clipboard
alias pwx="pwd | tr -d '\n' | xclip -sel c"

## Changes directory and lists content
lsd() {
    if [ -z "${1}" ]; then
        _error "navigation: missing path to access"
        return 1
    fi
    cd "${1}" && ls
}

## Creates a directory if needed and accesses it
mkcd() {
    if [ -z "${1}" ]; then
        _error "navigation: missing path to create and access"
        return 1
    fi
    mkdir -p "${1}" && cd "${1}" || return "${_KSCFG_ERROR}"
}

## Listing
_DEFAULT_THEME="catppuccin-mocha"
if command -v eza >/dev/null 2>&1; then
    # Generate the theme once and cache it (delete the cache to regenerate),
    # replacing any LS_COLORS set before (e.g. by the system's dircolors)
    _LS_COLORS_CACHE="${XDG_CACHE_HOME:-${HOME}/.cache}/kscfg/ls-colors-${_DEFAULT_THEME}"
    if [ ! -s "${_LS_COLORS_CACHE}" ] && command -v vivid >/dev/null 2>&1; then
        _debug "navigation: generating theme"
        mkdir -p "${_LS_COLORS_CACHE%/*}" &&
            vivid generate "${_DEFAULT_THEME}" > "${_LS_COLORS_CACHE}"
    fi
    if [ -s "${_LS_COLORS_CACHE}" ]; then
        read -r LS_COLORS < "${_LS_COLORS_CACHE}"
        export LS_COLORS
    fi

    alias l="eza"
    alias ls="eza -lh"
    alias la="eza -lhA"
fi

## Visualization
_TREE_IGNORE='.git|.env|.venv|.idea|.vscode|__pycache__'
# shellcheck disable=SC2139  # expand _TREE_IGNORE when defined
alias stree="tree -CFI '${_TREE_IGNORE}' --dirsfirst"
# shellcheck disable=SC2139
alias astree="tree -aCFI '${_TREE_IGNORE}' --dirsfirst"

## Load zoxide (with automatic shell resolution)
eval "$(zoxide init "${_KSCFG_SHELL}")"
if [ "${KSCFG_BINDINGS}" = 1 ] && [ "${_KSCFG_SHELL}" = "bash" ]; then
    bind "'\C-f':'zi\n'"
fi

## Path Aliases
export APPDATA="${HOME}/.local/share"
export APPBIN="${HOME}/.local/bin"
