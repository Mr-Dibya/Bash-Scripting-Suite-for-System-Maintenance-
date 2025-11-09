#!/bin/bash
# ==========================================
# System Maintenance Suite by Dibyajyoti Chand
# Day 4: Menu-Driven Automation
# ==========================================

while true; do
    clear
    echo "=========================================="
    echo "   SYSTEM MAINTENANCE SUITE BY DIBYAJYOTI "
    echo "=========================================="
    echo "1. Run Backup"
    echo "2. Update System"
    echo "3. Cleanup System"
    echo "4. View Logs"
    echo "5. Exit"
    echo "------------------------------------------"
    read -p "Enter your choice [1-5]: " choice

    case $choice in
        1)
            echo "[MENU] Running Backup..."
            bash ~/SytemMaintenanceSuiteByDibya/backup.sh
            read -p "Press Enter to continue..."
            ;;
        2)
            echo "[MENU] Updating System..."
            bash ~/SytemMaintenanceSuiteByDibya/update.sh
            read -p "Press Enter to continue..."
            ;;
        3)
            echo "[MENU] Cleaning System..."
            bash ~/SytemMaintenanceSuiteByDibya/cleanup.sh
            read -p "Press Enter to continue..."
            ;;
        4)
            echo "[MENU] Displaying logs..."
            echo "----- BACKUP LOG -----"
            cat ~/SytemMaintenanceSuiteByDibya/backup_log.txt 2>/dev/null || echo "No backup log found."
            echo "----- UPDATE LOG -----"
            cat ~/SytemMaintenanceSuiteByDibya/update_log.txt 2>/dev/null || echo "No update log found."
            echo "----- CLEANUP LOG -----"
            cat ~/SytemMaintenanceSuiteByDibya/cleanup_log.txt 2>/dev/null || echo "No cleanup log found."
            read -p "Press Enter to continue..."
            ;;
        5)
            echo "[MENU] Exiting Maintenance Suite. Goodbye!"
            exit 0
            ;;
        *)
            echo "Invalid choice! Please try again."
            sleep 1
            ;;
    esac
done
