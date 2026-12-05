#!/bin/bash
# Author: Lavanya Khandelwal

if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

source="$1"

if [ ! -d "$source" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

timestamp=$(date +%Y-%m-%d_%H-%M-%S)
filename="backup_$timestamp.tar.gz"

if tar -czf "$backup_dir/$filename" -C "$(dirname "$source")" "$(basename "$source")"; then
    size=$(du -h "$backup_dir/$filename" | cut -f1)
    echo "Backup created successfully!"
    echo "Filename: $filename"
    echo "Size: $size"
    echo "$(date) - Success: $filename ($size)" >> "$backup_dir/backup.log"
else
    echo "Backup failed."
    echo "$(date) - Backup failed" >> "$backup_dir/backup.log"
    exit 1
fi
