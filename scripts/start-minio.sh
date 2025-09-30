#!/bin/sh
# Read secrets into env vars
export MINIO_ROOT_USER=$(cat /run/secrets/minio_user)
export MINIO_ROOT_PASSWORD=$(cat /run/secrets/minio_password)

# Start MinIO
exec minio server /data --console-address ":9001"
