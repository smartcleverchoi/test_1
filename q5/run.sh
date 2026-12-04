#!/usr/bin/env bash
set -euo pipefail

# 필터를 실행하기 전에 ps 출력을 고정한다.
processes=$(LC_ALL=C ps -ef)
matches=$(printf '%s\n' "$processes" | { grep '[s]sh' || test "$?" -eq 1; } |
    awk '{
        name = $8
        sub(/^.*\//, "", name)
        if (name ~ /ssh/) print
    }')

if [[ -z $matches ]]; then
    echo 'No matching ssh processes.'
    exit 0
fi

printf '%s\n' "$matches"

printf '\nPID\n'
awk '{print $2}' <<< "$matches"
