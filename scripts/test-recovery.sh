#!/bin/bash
echo "=== Disaster Recovery Test ==="
START_TIME=$(date +%s)
docker-compose down
LATEST_BACKUP=$(ls backups/*.gpg | head -1)
gpg --decrypt --batch --passphrase-file secrets/backup_key.txt $LATEST_BACKUP | tar xzf - -C /
docker-compose up -d
while ! docker-compose ps | grep -q "healthy"; do sleep 1; done
END_TIME=$(date +%s)
RTO=$((END_TIME - START_TIME))
echo "RTO (Recovery Time): ${RTO} seconds"
echo "RPO (Recovery Point): 1 hour (backup frequency)"
docker exec photovault-db psql -U admin -d photovault -c "SELECT COUNT(*) FROM users;"
