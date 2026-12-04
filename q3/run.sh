#!/usr/bin/env bash
set -euo pipefail

content='echo "Sensitive information"'
if [[ ! -e ~/private.sh ]]; then
    printf '%s\n' "$content" > ~/private.sh
elif [[ $(cat ~/private.sh) != "$content" ]]; then
    echo 'private.sh already contains different text.' >&2
    exit 1
fi

before=$(stat -c '%a %A' ~/private.sh)
chmod 500 ~/private.sh
after=$(stat -c '%a %A' ~/private.sh)
ls -l ~/private.sh

if [[ $before != "$after" ]]; then
    cd -- "$(dirname -- "$0")"
    printf '%s | private.sh | chmod 500\n  %s -> %s\n' \
        "$(date -Iseconds)" "$before" "$after" >> change_log.txt
fi
