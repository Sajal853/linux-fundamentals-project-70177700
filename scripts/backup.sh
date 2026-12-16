#!/bin/bash
# Back up the website folder to a timestamped tar.gz and keep only the last 3 backups.
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SITE_DIR="$PROJECT_DIR/site"
BACKUP_DIR="$HOME/backups"
[ -d "$SITE_DIR" ] || { echo "ERROR: site folder not found: $SITE_DIR" >&2; exit 1; }
mkdir -p "$BACKUP_DIR" || { echo "ERROR: cannot create $BACKUP_DIR" >&2; exit 1; }
STAMP=$(date '+%Y%m%d-%H%M%S')
FILE="$BACKUP_DIR/site-backup-$STAMP.tar.gz"
tar -czf "$FILE" -C "$PROJECT_DIR" site || { echo "ERROR: backup failed" >&2; exit 1; }
# Keep only the newest 3 backups.
ls -1t "$BACKUP_DIR"/site-backup-*.tar.gz 2>/dev/null | tail -n +4 | while read -r old; do rm -f "$old"; done
echo "Backup created: $FILE"
exit 0
