#!/usr/bin/env bash
set -euo pipefail

SERVICES=("ssh" "cron")

for svc in "${SERVICES[@]}"; do
  if systemctl is-active --quiet "$svc"; then
    echo "[OK] $svc is running."
  else
    echo "[ALERT] $svc is down. Attempting restart..."
    sudo systemctl restart "$svc"
    if systemctl is-active --quiet "$svc"; then
      echo "[RECOVERED] $svc restarted successfully."
    else
      echo "[CRITICAL] Failed to restart $svc."
    fi
  fi
done
