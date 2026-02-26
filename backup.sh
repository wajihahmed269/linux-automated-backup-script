#!/bin/bash

# Source directory (jiska backup lena hai)
SOURCE="/home/$USER"

# Backup directory
BACKUP_DIR="/home/$USER/backup"

# Log file
LOG_FILE="/home/$USER/backup/backup.log"

# Date format
DATE=$(date +"%d-%m-%Y-%H-%M")

# Create backup folder if not exists
mkdir -p $BACKUP_DIR

# Backup file name
BACKUP_FILE="$BACKUP_DIR/backup-$DATE.tar.gz"

# Create compressed backup
tar -czf $BACKUP_FILE $SOURCE

# Log success message
echo "Backup created at $DATE" >> $LOG_FILE

# Delete backups older than 7 days
find $BACKUP_DIR -name "*.tar.gz" -type f -mtime +7 -delete
