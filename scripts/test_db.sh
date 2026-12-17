#!/usr/bin/env bash
# Crée une base temporaire, applique TOUTES les migrations Flyway dans l'ordre, lance les tests, puis supprime la base.
# Usage : scripts/test_db.sh        (variables : PGHOST PGPORT PGUSER PGPASSWORD, défauts localhost/5432/postgres/postgres)
set -euo pipefail
export PGHOST="${PGHOST:-localhost}" PGPORT="${PGPORT:-5432}" PGUSER="${PGUSER:-postgres}" PGPASSWORD="${PGPASSWORD:-postgres}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MIG="$ROOT/backend/src/main/resources/db/migration"
DB="mg_test_$$"
cleanup() { psql -q -d postgres -c "DROP DATABASE IF EXISTS $DB" >/dev/null 2>&1 || true; }
trap cleanup EXIT
psql -q -d postgres -c "CREATE DATABASE $DB" >/dev/null
echo "Base temporaire : $DB"
for f in $(ls "$MIG"/V*.sql | sort -V); do
  printf '  %s ... ' "$(basename "$f")"
  psql -q -d "$DB" -v ON_ERROR_STOP=1 -1 -f "$f" >/dev/null
  echo ok
done
echo "Tests :"
psql -d "$DB" -v ON_ERROR_STOP=1 -X -A -t -f "$ROOT/scripts/tests/verify_db.sql" | grep -v '^$' | sed 's/^/  /'
