# shellcheck shell=bash
# Two-sided prompt: path, git branch and jobs on the left, git user on the right
[ "${_KSCFG_SHELL}" = "bash" ] || return

_kscfg_dependency_add "tput"

## Collects the prompt parts into variables (read by PS1) and draws the right
## side, avoiding a subshell per part
_prompt_prepare() {
    _git_parse_branch >/dev/null
    _jobs_parse_numbers >/dev/null
    _git_parse_name >/dev/null

    if [ -n "${_GIT_NAME}" ]; then
        printf '%*s%s\r' "$((${COLUMNS:-$(tput cols)} - ${#_GIT_NAME}))" '' \
            "${_GIT_NAME}"
    fi
}
export PROMPT_COMMAND=_prompt_prepare

PS_PATH="\[\e[90m\]\W\[\e[00m\]"
PS_PROMPT="\[\e[35m\]λ\[\e[00m\] "
PS_GIT="\${_GIT_BRANCH}"
PS_JOBS="\[\e[90m\]\${_JOBS_COUNT}\[\e[00m\]"

export PS1=" ${PS_PATH}${PS_GIT}${PS_JOBS} ${PS_PROMPT}"
