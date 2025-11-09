#!/bin/bash
# maintenance_menu.sh - Complete System Maintenance Suite Menu

set -e
trap 'echo "[ERROR] Script failed at line $LINENO"; exit 1' ERR

BACKUP_SCRIPT="$HOME/maint-suit/backup.sh"
UPDATE_SCRIPT="$HOME/maint-suit/system_update.sh"
LOG_MONITOR_SCRIPT="$HOME/maint-suit/log_monitor.sh"

while true; do
    clear
    echo "==========================================="
    echo "   🧰 Linux System Maintenance Suite"
    echo "==========================================="
    echo "1. Run System Backup"
    echo "2. Run System Update & Cleanup"
    echo "3. Run Log Monitoring"
    echo "4. Exit"
    echo "==========================================="
    read -p "Enter your choice (1-4): " choice

    case $choice in
        1)
            echo "➡ Running Backup..."
            bash "$BACKUP_SCRIPT"
            read -p "✅ Press Enter to return to menu..."
            ;;
        2)
            echo "➡ Running System Update..."
            bash "$UPDATE_SCRIPT"
            read -p "✅ Press Enter to return to menu..."
            ;;
        3)
            echo "➡ Running Log Monitor..."
            bash "$LOG_MONITOR_SCRIPT"
            read -p "✅ Press Enter to return to menu..."
            ;;
        4)
            echo "✅ Exiting Maintenance Suite. Goodbye!"
            exit 0
            ;;
        *)
            echo "❌ Invalid choice. Please enter 1-4."
            sleep 2
            ;;
    esac
done
