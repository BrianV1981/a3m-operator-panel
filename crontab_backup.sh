#!/bin/bash
# Dynamically find the operator panel and server directories
PANEL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SERVER_DIR="$(dirname "$PANEL_DIR")"

BACKUP_DIR="$PANEL_DIR/cron_backups"
mkdir -p "$BACKUP_DIR"

DB_FILE="$SERVER_DIR/a3m_database.sqlite"
TIMESTAMP=`date +%F_%H-%M-%S`
BACKUP_FILE="$BACKUP_DIR/a3m_database_cron_$TIMESTAMP.sqlite"

if [ -f "$DB_FILE" ]; then
    cp "$DB_FILE" "$BACKUP_FILE"
    ls -t "$BACKUP_DIR"/a3m_database_cron_*.sqlite | tail -n +21 | xargs -r rm -f --
fi