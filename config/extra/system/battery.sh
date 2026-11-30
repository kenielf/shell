# shellcheck shell=sh
_kscfg_dependency_add "upower"

batinfo() {
    if [ "${1}" = "-l" ]; then
        while true; do
            info="$(upower -i "$(upower -e | grep 'BAT')")"

            clear
            echo "${info}" | head -n "$((${LINES:-24} - 1))"
            sleep 1
        done
    else
        upower -i "$(upower -e | grep 'BAT')"
    fi
}
