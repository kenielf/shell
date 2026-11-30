# shellcheck shell=sh
_kscfg_dependency_add "fzf"

## This must be a pipe separated list :D
JOB_BLACKLIST="zoxide"

## Get the amount of jobs as " (N)", or nothing (to be used in prompts)
## Also sets _JOBS_COUNT, so prompts can call it without a subshell
_jobs_parse_numbers() {
    _jobs=0
    while IFS= read -r _job; do
        [ -n "${_job}" ] || continue
        _skip=0
        _ifs="${IFS}"; IFS="|"
        for _pattern in ${JOB_BLACKLIST}; do
            case "${_job}" in *"${_pattern}"*) _skip=1 ;; esac
        done
        IFS="${_ifs}"
        [ "${_skip}" = 1 ] || _jobs=$((_jobs + 1))
    done <<EOF
$(jobs)
EOF
    _JOBS_COUNT=""
    if [ "${_jobs}" -ge 1 ]; then
        _JOBS_COUNT=" (${_jobs})"
    fi
    printf -- "%s\n" "${_JOBS_COUNT}"
}

## Move process to foreground interactively using fzf
fgi() {
    # Find all jobs that aren't done
    _jobs="$(jobs | grep -v 'Done' | wc -l)"

    if [ "${_jobs}" -ge 1 ]; then
        # Get job number and foreground it
        _chosen="$(jobs | fzf | grep -Po '\[[0-9]+\]' | tr -d '[]')"
        fg %${_chosen}
    fi
}

## Move process to background interactively using fzf
bgi() {
    # Find all jobs that aren't done
    _jobs="$(jobs | grep -v 'Done' | wc -l)"

    if [ "${_jobs}" -ge 1 ]; then
        # Get job number and foreground it
        _chosen="$(jobs | fzf | grep -Po '\[[0-9]+\]' | tr -d '[]')"
        bg %${_chosen}
    fi
}
