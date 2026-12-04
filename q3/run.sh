#!/usr/bin/env bash
set -euo pipefail

content='echo "Sensitive information"'
if [[ ! -e ~/private.sh ]]; then
    printf '%s\n' "$content" > ~/private.sh
elif [[ $(cat ~/private.sh) != "$content" ]]; then
    echo 'private.sh already contains different text.' >&2
    exit 1
fi

chmod 500 ~/private.sh
ls -l ~/private.sh
