#!/bin/sh

MINECRAFT_DIR="/opt/minecraft"
SCREEN_NAME="minecraft"
RUN_SCRIPT="$MINECRAFT_DIR/run.sh"
LOG_FILE="/opt/minecraft/logs/watchdog.log"

log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

if screen -list | grep -q "$SCREEN_NAME"; then
    exit 0
else
    log_message "WARNING: Minecraft server is down! Attempting restart..."

    cd "$MINECRAFT_DIR"
    screen -dmS "$SCREEN_NAME" sh "$RUN_SCRIPT"

    sleep 5
    if screen -list | grep -q "$SCREEN_NAME"; then
        log_message "Minecraft server restarted successfully."
    else
        log_message "ERROR: Failed to restart Minecraft server!"
    fi
fi
