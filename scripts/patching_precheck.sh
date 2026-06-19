#!/usr/bin/env bash
set -euo pipefail

echo "Hostname: $(hostname)"
echo "Kernel: $(uname -r)"
echo "Uptime:"
uptime

echo "Disk usage:"
df -h

echo "Available updates:"
if command -v yum >/dev/null 2>&1; then
  yum check-update || true
elif command -v apt >/dev/null 2>&1; then
  apt list --upgradable || true
fi
