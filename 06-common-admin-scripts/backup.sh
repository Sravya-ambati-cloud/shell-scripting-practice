#!/bin/bash
set -e

src_dir="$HOME/documents"
backup_dir="$HOME/backups"
timestamp=$(date +%Y%m%d_%H%M%S)

if [ ! -d "$src_dir" ]; then
    echo "Source directory does not exist: $src_dir"
    exit 1
fi

mkdir -p "$backup_dir"
tar -czf "$backup_dir/backup_$timestamp.tar.gz" -C "$src_dir" .

echo "Backup created: $backup_dir/backup_$timestamp.tar.gz"
