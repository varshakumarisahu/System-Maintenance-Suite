#!/bin/bash
# backup.sh — Automated system backup script

set -e
trap 'echo "[ERROR] Script failed at line $LINENO" | tee -a "$LOG_FILE"; exit 1' ERR

# Define paths
BACKUP_SRC="$HOME/Documents"
BACKUP_DEST="$HOME/system_backups"
LOG_FILE="$HOME/maint-suit/logs/backup.log"

# Ensure destination and log directories exist
mkdir -p "$BACKUP_DEST"
mkdir -p "$(dirname "$LOG_FILE")"

# Create filename with timestamp
FILENAME="backup_$(date +%Y%m%d_%H%M%S).tar.gz"

# Start logging
echo "[$(date)] Starting backup..." | tee -a "$LOG_FILE"

# Validate source directory
if [ ! -d "$BACKUP_SRC" ]; then
    echo "[$(date)] ❌ Source folder not found: $BACKUP_SRC" | tee -a "$LOG_FILE"
    exit 1
fi

# Perform backup
tar -czf "$BACKUP_DEST/$FILENAME" "$BACKUP_SRC" >>"$LOG_FILE" 2>&1

# Log success
echo "[$(date)] ✅ Backup completed successfully: $FILENAME" | tee -a "$LOG_FILE"
