#!/bin/bash
# Nightly Postgres dump for a self-hosted n8n, keeping 14 days.
# Full guide (incl. the encryption-key trap and restore): https://nodevstack.com/guides/back-up-self-hosted-n8n/
set -e
DIR=/opt/n8n/backups
COMPOSE=/opt/n8n/docker-compose.yml
mkdir -p "$DIR"
STAMP=$(date +%F)
docker compose -f "$COMPOSE" exec -T db \
  pg_dump -U n8n n8n | gzip > "$DIR/n8n-$STAMP.sql.gz"
find "$DIR" -name 'n8n-*.sql.gz' -mtime +14 -delete
