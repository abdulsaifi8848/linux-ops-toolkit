#!/usr/bin/env bash
set -euo pipefail

LOG_DIR="${1:-/var/log}"
RETENTION_DAYS="${2:-14}"

if [[ ! -d "$LOG_DIR" ]]; then
  echo "Error: Directory '$LOG_DIR' does not exist."
  exit 1
fi

echo "Scanning '$LOG_DIR' for .log files older than $RETENTION_DAYS days..."
find "$LOG_DIR" -type f -name "*.log" -mtime +"$RETENTION_DAYS" -print -delete
echo "Cleanup complete."
