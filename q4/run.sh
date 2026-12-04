#!/usr/bin/env bash
set -euo pipefail

mkdir -p ~/logs/old_logs
touch ~/logs/app.log ~/logs/error.log ~/logs/old_logs/app_old.log
find ~ -type f -name '*.log' | sort
find ~ -type f -name '*.log' | wc -l
