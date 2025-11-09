#!/bin/bash
# ============================================
# Before adding error handling:-
# ============================================
# LOG_FILE="$HOME/SytemMaintenanceSuiteByDibya/backup_log.txt"
# echo "[Backup] Starting backup at $(date)" | tee -a "$LOG_FILE"
# mkdir -p ~/backup_folder
# cp -r ~/Documents ~/backup_folder/
# echo "[Backup] Backup completed at $(date)" | tee -a "$LOG_FILE"

# ============================================
# After adding error handling:-
# ============================================
LOG_DIR="$HOME/SytemMaintenanceSuiteByDibya"
LOG_FILE="$LOG_DIR/backup_log.txt"
MAIN_LOG="$LOG_DIR/main_log.txt"
BACKUP_DIR="$HOME/backup_folder"

# Ensure log directory exists
mkdir -p "$LOG_DIR"

{
echo "[Backup] Starting backup at $(date)"
mkdir -p "$BACKUP_DIR"

if [ $? -ne 0 ]; then
    echo "[Backup][Error] Failed to create backup directory: $BACKUP_DIR"
    exit 1
fi

cp -r "$HOME/Documents" "$BACKUP_DIR/" 2>/dev/null
if [ $? -eq 0 ]; then
    echo "[Backup] Documents backup completed successfully!"
else
    echo "[Backup][Warning] Some files may not have been copied."
fi

echo "[Backup] Backup finished at $(date)"
} | tee -a "$LOG_FILE" "$MAIN_LOG"

