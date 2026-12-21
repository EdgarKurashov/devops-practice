#!/bin/bash
SRC="$HOME/devops-practice/"
DEST="$HOME/backups"
mkdir -p "$DEST"
tar -czf "$DEST/backup-$(date +%Y%m%d-%H%M).tar.gz" "$SRC"
echo "Backup created in $DEST"
