
#!/bin/bash
# Author: Hans Aggarwal
# Purpose: Create a compressed backup of a folder

# Check whether an argument was provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check whether the folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp and archive filename
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Create compressed archive
if tar -czf "$BACKUP_FILE" -C "$(dirname "$1")" "$(basename "$1")"; then
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')
    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $SIZE"
    echo "$(date '+%Y-%m-%d %H:%M:%S') - SUCCESS: $BACKUP_FILE ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup creation failed."
    echo "$(date '+%Y-%m-%d %H:%M:%S') - FAILED: $1" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
