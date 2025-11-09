#!/bin/bash
# ============================================
# Before adding error handling:-
# ============================================
# LOG_FILE="$HOME/SytemMaintenanceSuiteByDibya/cleanup_log.txt"
# echo "[Cleanup] Cleaning system..." | tee -a "$LOG_FILE"
# sudo apt clean -y && sudo apt autoremove -y
# sudo rm -rf /tmp/*
# echo "[Cleanup] Cleanup complete." | tee -a "$LOG_FILE"

# ============================================
# After adding error handling:-
# ============================================
LOG_DIR="$HOME/SytemMaintenanceSuiteByDibya"
LOG_FILE="$LOG_DIR/cleanup_log.txt"
MAIN_LOG="$LOG_DIR/main_log.txt"

mkdir -p "$LOG_DIR"

{
echo "[Cleanup] Starting cleanup at $(date)"

sudo apt clean -y && sudo apt autoremove -y && sudo rm -rf /tmp/*

if [ $? -eq 0 ]; then
    echo "[Cleanup] Cleanup completed successfully."
else
    echo "[Cleanup][Error] Issues encountered during cleanup."
fi

echo "[Cleanup] Finished at $(date)"
} | tee -a "$LOG_FILE" "$MAIN_LOG"

