#!/bin/bash

set -euo pipefail

SOURCE=$1
DEST=$2

if [ ! -d "$SOURCE" ]; then
    echo "Source directory does not exist"
    exit 1
fi

mkdir -p "$DEST"

DATE=$(date +%Y-%m-%d_%H-%M-%S)

BACKUP_FILE="$DEST/backup-$DATE.tar.gz"

tar -czf "$BACKUP_FILE" "$SOURCE"

if [ -f "$BACKUP_FILE" ]; then
    echo "Backup successful"
    echo "File: $BACKUP_FILE"

    du -h "$BACKUP_FILE"
else
    echo "Backup failed"
    exit 1
fi

find "$DEST" -name "*.tar.gz" -mtime +14 -delete
