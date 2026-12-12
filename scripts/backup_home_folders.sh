#!/bin/bash

# Set target directory
TARGET_DIR="/mnt/synologynas/OneDrive/Jon/Backups in OneDrive/ha-gen2 backup"

# Create timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_NAME="backup_home_folders_script_${TIMESTAMP}.zip"
BACKUP_PATH="${TARGET_DIR}/${BACKUP_NAME}"

# Define source folders
SOURCES=(
    "/home/nas_user"
    "/home/ha_user"
    "/home/jweymarn"
)

# Define exclusions
EXCLUDES=(

    # --------------------------------------------------
    # Home Assistant
    # --------------------------------------------------
    "/home/ha_user/homeassistant/backups/*"
    "/home/ha_user/homeassistant/.cache/*"

    # Recorder database (recreated from history)
    "/home/ha_user/homeassistant/home-assistant_v2.db"
    "/home/ha_user/homeassistant/home-assistant_v2.db-shm"
    "/home/ha_user/homeassistant/home-assistant_v2.db-wal"

    # --------------------------------------------------
    # AdGuard
    # --------------------------------------------------
    "/home/ha_user/adguard/work/*"

    # --------------------------------------------------
    # ESPHome
    # --------------------------------------------------
    "/home/ha_user/esphome/.esphome/*"
    "/home/ha_user/esphome/secrets.yaml"

    # --------------------------------------------------
    # VSCode Remote
    # --------------------------------------------------
    "/home/ha_user/.vscode-server/cli/*"
    "/home/ha_user/.vscode-server/data/logs/*"

    # --------------------------------------------------
    # Mosquitto
    # --------------------------------------------------
    "/home/ha_user/mosquitto/log/*"
    "/home/ha_user/mosquitto/logs/*"

    # --------------------------------------------------
    # Nginx Proxy Manager
    # --------------------------------------------------
    "/home/ha_user/npm/data/logs/*"

    # --------------------------------------------------
    # Immich (keep compose/env files, exclude data)
    # --------------------------------------------------
    "/home/nas_user/docker/immich/library/*"
    "/home/nas_user/docker/immich/model-cache/*"
    "/home/nas_user/docker/immich/postgres/*"

    # --------------------------------------------------
    # Minecraft
    # --------------------------------------------------
    "/home/jweymarn/docker/minecraft/crafty/backups/*"
    "/home/jweymarn/docker/minecraft/crafty/logs/*"
    "/home/jweymarn/docker/minecraft/crafty/servers/*"

    # --------------------------------------------------
    # Valheim
    # --------------------------------------------------
    "/home/jweymarn/docker/valheim/data/*"
    "/home/jweymarn/docker/valheim/data-old/*"
    "/home/jweymarn/docker/valheim/config/backups/*"
    "/home/jweymarn/docker/valheim/config/worlds_local/*"
    "/home/jweymarn/docker/valheim/config/cache/*"

    # --------------------------------------------------
    # Jellyfin 
    # --------------------------------------------------
    "/home/nas_user/docker/media/jellyfin/cache/*"
    "/home/nas_user/docker/media/jellyfin/config/metadata/*"
    "/home/nas_user/docker/media/jellyfin/config/data/subtitles/*"

    # --------------------------------------------------
    # General caches
    # --------------------------------------------------
    "/home/jweymarn/.cache/*"
    "/home/ha_user/.cache/*"
    "/home/nas_user/.cache/*"

    # --------------------------------------------------
    # Optional: local trash
    # --------------------------------------------------
    "/home/jweymarn/.local/share/Trash/*"

    # --------------------------------------------------
    # Generic exclusions
    # --------------------------------------------------
    "*.db-shm"
    "*.db-wal"
    "*.pyc"
    "*.pid"
    "*.lock"
    "*.log"
    "*.log.*"

    "/home/*/docker/*/qBittorrent/ipc-socket"
    "*/ipc-socket"
    "*.sock"

    "/home/ha_user/.vscode-server/extensions/*"
    "/home/jweymarn/docker/free-games-claimer/browser/cache2/*"
    "/home/jweymarn/docker/obsidian/.cache/*"

)

# Build zip command
ZIP_CMD=(zip -r --symlinks "$BACKUP_PATH")

# Add sources
ZIP_CMD+=("${SOURCES[@]}")

# Add exclusions
for EXCLUDE in "${EXCLUDES[@]}"; do
    ZIP_CMD+=("-x" "$EXCLUDE")
done

# Run the command
echo "Running backup..."

if "${ZIP_CMD[@]}"; then
    echo "Backup completed: $BACKUP_PATH"
else
    echo "Backup FAILED"
    exit 1
fi
