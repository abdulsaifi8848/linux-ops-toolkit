#!/usr/bin/env bash
set -euo pipefail

CONFIG_FILE="$(dirname "$0")/../config/thresholds.conf"
[[ -f "$CONFIG_FILE" ]] && source "$CONFIG_FILE"

DISK_USAGE_MAX=${DISK_USAGE_MAX:-90}
MEM_USAGE_MAX=${MEM_USAGE_MAX:-85}

echo "========================================"
echo "  SYSTEM HEALTH REPORT - $(hostname)"
echo "  Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo "========================================"

echo -e "\n[Uptime & Load]"
uptime

echo -e "\n[Memory Usage]"
free -h

MEM_PCT=$(free | awk '/Mem:/ {printf("%.0f", $3/$2 * 100)}')
if (( MEM_PCT >= MEM_USAGE_MAX )); then
  echo "WARNING: Memory usage is at ${MEM_PCT}% (Threshold: ${MEM_USAGE_MAX}%)"
fi

echo -e "\n[Disk Usage]"
df -h --output=source,size,used,avail,pcent,target -x tmpfs -x devtmpfs

ROOT_DISK_PCT=$(df / | awk 'NR==2 {gsub("%",""); print $5}')
if (( ROOT_DISK_PCT >= DISK_USAGE_MAX )); then
  echo "WARNING: Root disk usage is at ${ROOT_DISK_PCT}% (Threshold: ${DISK_USAGE_MAX}%)"
fi
