#!/bin/sh

# Backup timestamp
TIMESTAMP=$(date +"%Y%m%d-%H%M%S")
BACKUP_FILE="/backups/backup-$TIMESTAMP.tar.gz.gpg"

echo "Starting backup at $TIMESTAMP"

# Tar PostgreSQL data and MinIO data
tar -czf - /var/lib/postgresql/data /data | \
gpg --batch --yes --passphrase-file /run/secrets/backup_key -c -o "$BACKUP_FILE"

echo "Backup completed: $BACKUP_FILE"
