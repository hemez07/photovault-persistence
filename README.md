# PhotoVault Persistence Architecture

## Overview
This project demonstrates containerized persistence and secure data management using Docker:

- **MinIO**: S3-compatible object storage with versioning and lifecycle policy
- **PostgreSQL**: Relational database with Docker volumes
- **Encrypted Backups**: Automated backups using GPG
- **Recovery Metrics**: RTO (Recovery Time Objective) and RPO (Recovery Point Objective)

## Setup Instructions

1. **Clone the repository**
```bash
git clone <repo_url>
cd photovault-persistence
Generate secrets

bash scripts/generate-secrets.sh


Start Docker stack

docker-compose up -d


Access MinIO Web Console

URL: http://localhost:9001

Username/password: in secrets/minio_user.txt and secrets/minio_password.txt

Backup manually

docker exec photovault-backup sh /backup.sh


Test recovery

bash scripts/test-recovery.sh

Architecture

MinIO and PostgreSQL data persisted via Docker volumes

Secrets managed securely with Docker secrets

Automated encrypted backups run hourly

Recovery scripts measure RTO/RPO and validate data integrity


---

## **2️⃣ Video Demonstration Plan (5-7 Minutes)**

Here’s a **minute-by-minute plan** for your 5-7 min video:

| **Segment** | **Duration** | **What to Show** |
|-------------|-------------|-----------------|
| Stack Deployment | 1 min | Run `docker-compose up -d`, show all containers starting, health checks (`docker-compose ps`) |
| Data Persistence Demo | 2 min | Upload a file to MinIO, insert a row in PostgreSQL, stop containers, restart (`docker-compose down && up -d`), show data still exists |
| Backup & Recovery | 2 min | Trigger manual backup, show `.gpg` encrypted backup, run recovery script, show RTO/RPO measured, verify PostgreSQL table |
| Security Measures | 1 min | Show secrets folder is ignored in repo, demonstrate encrypted backup, explain access control (MinIO + PostgreSQL credentials) |
| Lessons Learned | 1 min | Explain challenges faced, difference between volumes vs cloud storage, importance of encryption, and persistence strategies |

---
