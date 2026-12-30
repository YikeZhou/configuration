# Run from the repo root with bash or zsh. No model calls.
set -eu
. ./.bash_aliases
export PATH="$PWD:$PATH"
pi() {
    [ "$PWD" = /tmp ] && [ "$*" = '-nc -na -nt -p --no-session test' ] || return 1
    printf '# Hello 中文\n'
    return 23
}

rc=0
raw=$(huh test) || rc=$?
[ "$rc" -eq 23 ] && [ "$raw" = '# Hello 中文' ] || exit 1
rendered=$(printf '%s\n' "$raw" | huh-md 80)
[[ $rendered == *'Hello 中文'* && $rendered != *'# Hello'* ]]
if [ -t 1 ]; then
    rc=0
    huh test || rc=$?
    [ "$rc" -eq 23 ]
fi
