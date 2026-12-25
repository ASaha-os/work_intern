
#!/bin/bash

# Source folder
SOURCE="$HOME/important-data"

# Backup destination
DEST="$HOME/backups"

# Create timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create destination folder
mkdir -p "$DEST"

# Check source folder
if [ ! -d "$SOURCE" ]; then
    echo "Error: Source folder does not exist!"
    exit 1
fi

# Create compressed archive
tar -czf "$DEST/backup_$TIMESTAMP.tar.gz" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

# Check result
if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Archive: $DEST/backup_$TIMESTAMP.tar.gz"
else
    echo "Backup failed!"
    exit 1
fi
