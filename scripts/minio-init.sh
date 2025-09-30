#!/bin/sh
sleep 10
mc alias set local http://minio:9000 $MINIO_ROOT_USER $MINIO_ROOT_PASSWORD
mc mb local/photos
mc mb local/thumbnails
mc versioning enable local/photos

cat > /tmp/lifecycle.json << EOL
{
  "Rules": [{
    "ID": "DeleteOldVersions",
    "Status": "Enabled",
    "Expiration": {
      "Days": 30,
      "ExpiredObjectDeleteMarker": true
    }
  }]
}
EOL
mc ilm import local/photos < /tmp/lifecycle.json

