#!/bin/bash
# backup.sh (poziom podstawowy)
SRC="$HOME/Documents $HOME/Pictures"
DEST="$HOME/backups/backup-$(date +%F-%H%M)"
mkdir -p "$DEST"
for d in $SRC; do
  rsync -a "$d"/ "$DEST"/$(basename "$d")/
done
echo "Backup ukończony: $DEST"
