#!/usr/bin/env bash
set -euo pipefail

DB_PATH="${1:-data/matrix-bridge-messager.db}"
BACKUP_DIR="${BACKUP_DIR:-backups/sqlite}"
RETENTION_DAYS="${RETENTION_DAYS:-14}"

if [ ! -f "$DB_PATH" ]; then
  echo "SQLite database file not found: $DB_PATH" >&2
  exit 1
fi

mkdir -p "$BACKUP_DIR"
STAMP="$(date +%Y%m%d_%H%M%S)"
BASE="$(basename "$DB_PATH")"
OUT="$BACKUP_DIR/${BASE%.db}_$STAMP.db"

cp "$DB_PATH" "$OUT"

echo "SQLite backup created: $OUT"
find "$BACKUP_DIR" -type f -name '*.db' -mtime +"$RETENTION_DAYS" -delete
