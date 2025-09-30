#!/bin/bash
mkdir -p secrets
openssl rand -base64 32 > secrets/db_password.txt
openssl rand -base64 32 > secrets/minio_password.txt
openssl rand -base64 32 > secrets/backup_key.txt
echo "admin" > secrets/db_user.txt
echo "minioadmin" > secrets/minio_user.txt
chmod 600 secrets/*
echo "Secrets generated successfully!"
