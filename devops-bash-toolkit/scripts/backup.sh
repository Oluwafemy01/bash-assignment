#!/bin/bash

report_date=$(date +"%Y-%m-%d")
extension=".log"
REPORT_FILE="logs/backup"
REPORT_OUTPUT="$REPORT_FILE""$report_date""$extension"

# Prompt the user for input and store it in the 'folder' variable
read -r -p "Enter a directory path: " folder
timestamp="$(date "+%Y-%m-%d")"
final_dir="$folder""_""$timestamp"

# Directory containing your backups
BACKUP_DIR="backup"

if [[ -d "$final_dir" ]]; then
    echo "directory exists" >> "$REPORT_OUTPUT"
fi

# mkdir $BACKUP_DIR/$final_dir
cd $BACKUP_DIR
echo "change directory to the backup dir" >> "$REPORT_OUTPUT"
tar -czvf "$final_dir".tar.gz "$final_dir"
echo "folder have been compressed using the tar command" >> "$REPORT_OUTPUT"

# List files by time (newest first), skip the first 5, and remove the rest
ls -t | tail -n +6 | xargs -d '\n' rm -rf --

echo "5 old files have been removed" >> "$REPORT_OUTPUT"
