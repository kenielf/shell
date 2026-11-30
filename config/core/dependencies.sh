# shellcheck shell=sh
_KSCFG_SHELL_DEPENDENCIES=""

## Adds a dependency from a module to the shell dependency list
_kscfg_dependency_add() {
    if [ -n "${1}" ]; then
        for dep in ${1}; do
            # Skip duplicates
            case " ${_KSCFG_SHELL_DEPENDENCIES} " in
                *" ${dep} "*) ;;
                *) _KSCFG_SHELL_DEPENDENCIES="${_KSCFG_SHELL_DEPENDENCIES:+${_KSCFG_SHELL_DEPENDENCIES} }${dep}" ;;
            esac
        done
    fi
}

## Checks for any missing dependencies
_kscfg_dependency_check() {
    missing=""
    missing_count=0
    for dep in ${_KSCFG_SHELL_DEPENDENCIES}; do
        # Check if the command exists on the system
        if ! command -v "${dep}" >/dev/null 2>&1; then
            missing="${missing:+${missing} }${dep}"
            missing_count=$((missing_count + 1))
        fi
    done

    if [ -n "${missing}" ]; then
        _error "dependencies: missing ${missing_count} dependencies"
        _error "dependencies: $(_join "${missing}")"
    fi
}

## Prints all dependencies
_kscfg_dependency_print() {
    _max_size="$((COLUMNS - 22))" # $COLUMNS - '[INFO] dependencies: '
    # shellcheck disable=SC2086
    sorted="$(set -f; printf -- '%s\n' ${_KSCFG_SHELL_DEPENDENCIES} | sort)"

    unset deps
    for dep in ${sorted}; do
        next="${deps:+${deps}, }${dep}"
        next_size="${#next}"
        if [ "${next_size}" -ge "${_max_size}" ]; then
            _info "dependencies: ${deps}"
            next="${dep}"
        fi
        deps="${next}"
    done

    if [ -n "${next}" ]; then
        _info "dependencies: ${deps}"
    fi
}
