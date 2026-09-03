#!/bin/bash

set -euo pipefail

LOG_DIR=$1

if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory does not exist"
    exit 1
fi

echo "Compressing log files older than 7 days..."

COMPRESSED=$(find "$LOG_DIR" -name "*.log" -mtime +7 -exec gzip {} \; | wc -l)

echo "Deleting compressed files older than 30 days..."

DELETED=$(find "$LOG_DIR" -name "*.gz" -mtime +30 -delete | wc -l)

echo "Compressed files: $COMPRESSED"
echo "Deleted files: $DELETED"
