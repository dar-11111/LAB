#!/bin/bash

SOURCE="/etc"
BACKUP_DIR="$HOME/etc_backups"
DATE=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/etc_backup_$DATE.tar.gz"

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Create compressed backup
tar -czf "$BACKUP_FILE" "$SOURCE"

# Remove backups older than 7 days
find "$BACKUP_DIR" -type f -name "etc_backup_*.tar.gz" -mtime +7 -delete

echo "Backup of /etc completed successfully."
