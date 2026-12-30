huh() (
    cd /tmp || exit 1
    if [ "$#" -eq 0 ]; then
        pi -nc -na -nt
        exit
    fi

    set -- -nc -na -nt -p --no-session "$@"
    if [ ! -t 1 ] || ! command -v huh-md >/dev/null ||
       ! command -v node >/dev/null || ! command -v less >/dev/null; then
        pi "$@"
        exit
    fi

    local arg cols
    for arg do
        case $arg in
            --) break ;;
            --mode|--help|-h|--version|-v|--export) pi "$@"; exit ;;
        esac
    done

    cols=${COLUMNS:-$(tput cols 2>/dev/null || echo 80)}
    set -o pipefail
    pi "$@" | huh-md "$cols" | less -RFX || {
        # Prefer Pi's status even if the renderer or pager also failed.
        local rc=$? pi_rc=${PIPESTATUS[0]:-${pipestatus[1]}}
        exit "$((pi_rc ? pi_rc : rc))"
    }
)
