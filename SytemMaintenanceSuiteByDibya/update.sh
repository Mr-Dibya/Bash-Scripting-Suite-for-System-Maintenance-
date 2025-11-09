#!/bin/bash
# ============================================
# Before adding error handling:-
# ============================================
# LOG_FILE="$HOME/SystemMaintenanceSuiteByDibya/update_log.txt"
# echo "[Update] Updating system..." | tee -a "$LOG_FILE"
# sudo apt update -y && sudo apt upgrade -y
# echo "[Update] Update completed." | tee -a "$LOG_FILE"

# ============================================
# After adding error handling:-
# ============================================
LOG_DIR="$HOME/SytemMaintenanceSuiteByDibya"
LOG_FILE="$LOG_DIR/update_log.txt"
MAIN_LOG="$LOG_DIR/main_log.txt"

mkdir -p "$LOG_DIR"

{
echo "[Update] Starting system update at $(date)"
sudo apt update -y && sudo apt upgrade -y && sudo apt autoremove -y

if [ $? -eq 0 ]; then
    echo "[Update] System updated successfully."
else
    echo "[Update][Error] Some updates failed."
fi

echo "[Update] Finished at $(date)"
} | tee -a "$LOG_FILE" "$MAIN_LOG"

