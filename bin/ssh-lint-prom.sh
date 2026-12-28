#!/bin/sh
set -eu
cfg="${SSH_CFG:-$HOME/.ssh/config}"
cap="${MAX_LINES:-200}"
warn=0
while IFS= read -r line; do
  case "$line" in *ForwardAgent\ yes*) warn=$((warn + 1)) ;; esac
done <<EOF
$(head -n "$cap" "$cfg")
EOF
printf 'ssh_config_warnings %d\n' "$warn"