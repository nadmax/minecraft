#!/bin/sh

MINECRAFT_DIR="/opt/minecraft"
SCREEN_NAME="minecraft"
RUN_SCRIPT="$MINECRAFT_DIR/run.sh"
LOG_FILE="/opt/minecraft/logs/restart.log"

log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log_message "Starting Minecraft server restart..."

if screen -list | grep -q "$SCREEN_NAME"; then
    log_message "Found screen session '$SCREEN_NAME'. Stopping server..."
    screen -S "$SCREEN_NAME" -p 0 -X stuff "stop^M"
    sleep 30

    if screen -list | grep -q "$SCREEN_NAME"; then
        log_message "Force quitting screen session..."
        screen -S "$SCREEN_NAME" -X quit
        sleep 5
    fi

    log_message "Server stopped successfully."
else
    log_message "No existing screen session found."
fi

log_message "Starting Minecraft server..."
cd "$MINECRAFT_DIR"
screen -dmS "$SCREEN_NAME" sh "$RUN_SCRIPT"

sleep 5
if screen -list | grep -q "$SCREEN_NAME"; then
    log_message "Minecraft server started successfully in screen session '$SCREEN_NAME'."
else
    log_message "ERROR: Failed to start Minecraft server!"
fi
