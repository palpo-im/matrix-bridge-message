#!/usr/bin/env bash
set -euo pipefail

CONTAINER="${DB_CONTAINER:-matrix-bridge-messager-db}"
DB_USER="${POSTGRES_USER:-message_bridge}"
DB_NAME="${POSTGRES_DB:-message_bridge}"
BACKUP_DIR="${BACKUP_DIR:-backups/postgres}"
RETENTION_DAYS="${RETENTION_DAYS:-14}"

mkdir -p "$BACKUP_DIR"
STAMP="$(date +%Y%m%d_%H%M%S)"
OUT="$BACKUP_DIR/${DB_NAME}_$STAMP.sql.gz"

docker exec "$CONTAINER" pg_dump -U "$DB_USER" "$DB_NAME" | gzip > "$OUT"

echo "PostgreSQL backup created: $OUT"
find "$BACKUP_DIR" -type f -name '*.sql.gz' -mtime +"$RETENTION_DAYS" -delete
