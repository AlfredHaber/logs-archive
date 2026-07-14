#!/bin/sh

# Check if a log directory was provided
if [ -z "$1" ]; then
    echo "Usage: $0 <log-directory>"
    exit 1
fi

LOG_DIR="$1"

# Check if directory exists
if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory does not exist: $LOG_DIR"
    exit 1
fi

# Directory to store archives
ARCHIVE_DIR="archives"

# Create archive directory
mkdir -p "$ARCHIVE_DIR"

# Create timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create archive filename
ARCHIVE_FILE="logs_archive_${TIMESTAMP}.tar.gz"

# Full archive path
ARCHIVE_PATH="$ARCHIVE_DIR/$ARCHIVE_FILE"

# Compress logs
tar -czf "$ARCHIVE_PATH" "$LOG_DIR"

# Check result
if [ $? -eq 0 ]; then
    echo "Archive created successfully: $ARCHIVE_PATH"

    # Save archive information
    echo "Archive created: $(date) - $ARCHIVE_PATH" >> archive.log
else
    echo "Error: Failed to create archive"
    exit 1
fi