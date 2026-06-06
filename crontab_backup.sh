#!/bin/bash
BACKUP_DIR="/home/brian-vasquez/aim-arma/projects/archives/database_exports/cron_backups"
mkdir -p "$BACKUP_DIR"
DB_FILE="/home/brian-vasquez/arma3server/a3m_database.sqlite"
TIMESTAMP=`date +%F_%H-%M-%S`
BACKUP_FILE="$BACKUP_DIR/a3m_database_cron_$TIMESTAMP.sqlite"
if [ -f "$DB_FILE" ]; then
    cp "$DB_FILE" "$BACKUP_FILE"
    ls -t "$BACKUP_DIR"/a3m_database_cron_*.sqlite | tail -n +21 | xargs -r rm -f --
fi
