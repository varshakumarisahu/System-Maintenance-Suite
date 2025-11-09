#!/bin/bash
# log_monitor.sh - Monitor system logs for warnings and errors

set -e
trap 'echo "[ERROR] Script failed at line $LINENO"; exit 1' ERR

LOG_FILE="/var/log/syslog"              # System log file
ALERT_LOG="$HOME/maint-suit/logs/alert.log"

mkdir -p "$(dirname "$ALERT_LOG")"

echo "[$(date)] 🔍 Checking logs for warnings/errors..." | tee -a "$ALERT_LOG"

# Look for keywords
grep -Ei "error|fail|critical|warning" "$LOG_FILE" >> "$ALERT_LOG" 2>&1

if [ $? -eq 0 ]; then
    echo "[$(date)] ⚠ Alerts found in system logs!" | tee -a "$ALERT_LOG"
else
    echo "[$(date)] ✅ No alert conditions found." | tee -a "$ALERT_LOG"
fi
