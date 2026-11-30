# shellcheck shell=bash
# Two-sided prompt: path, git branch and jobs on the left, git user on the right
[ "${_KSCFG_SHELL}" = "bash" ] || return

_kscfg_dependency_add "tput"

## Draws the right side of the prompt before PS1 is printed
_prompt_prepare() {
    columns="${COLUMNS:-$(tput cols)}"
    right_text="$(eval "echo \"${RPS1}\"")"
    right_text_length=${#right_text}
    printf '%*s%s\r' "$((columns - right_text_length))" '' "${right_text}"
}
export PROMPT_COMMAND=_prompt_prepare

PS_PATH="\[\e[90m\]\W\[\e[00m\]"
PS_PROMPT="\[\e[35m\]λ\[\e[00m\] "
PS_GIT="\$(_git_parse_branch)"
PS_JOBS="\[\e[90m\]\$(_jobs_parse_numbers)\[\e[00m\]"

export PS1=" ${PS_PATH}${PS_GIT}${PS_JOBS} ${PS_PROMPT}"
export RPS1="\$(_git_parse_name)"
