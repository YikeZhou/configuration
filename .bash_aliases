huh() (
    cd /tmp || exit 1
    if [ "$#" -eq 0 ]; then
        pi -nc -na -nt
    else
        pi -nc -na -nt -p --no-session "$@"
    fi
)
