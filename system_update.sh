#!/bin/bash
# system_update.sh - Automatic system update and cleanup script

set -e
trap 'echo "[ERROR] Script failed at line $LINENO"; exit 1' ERR

LOG_FILE="$HOME/maint-suit/logs/update.log"
mkdir -p "$(dirname "$LOG_FILE")"

echo "[$(date)] 🔄 Starting system update..." | tee -a "$LOG_FILE"

sudo apt update -y >>"$LOG_FILE" 2>&1
sudo apt upgrade -y >>"$LOG_FILE" 2>&1
sudo apt autoremove -y >>"$LOG_FILE" 2>&1
sudo apt clean >>"$LOG_FILE" 2>&1

echo "[$(date)] ✅ System update & cleanup completed successfully!" | tee -a "$LOG_FILE"
