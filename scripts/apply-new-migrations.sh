#!/bin/sh
# Applies each db/migrations/*.sql not yet recorded in applied_migrations, in name order, with psql. The Action sets PGHOST,
# PGPORT, PGUSER, PGPASSWORD and PGDATABASE for each run. The bookkeeping table is created only when missing, so a run with
# nothing new executes no DDL.
set -eu
PSQL="${PSQL:-psql -X -q}"
if [ -z "$($PSQL -At -c "SELECT to_regclass('public.applied_migrations')")" ]; then
  $PSQL -v ON_ERROR_STOP=1 -c 'CREATE TABLE applied_migrations (name text PRIMARY KEY)'
fi
for f in db/migrations/*.sql; do
  name=$(basename "$f")
  [ "$($PSQL -At -c "SELECT count(*) FROM applied_migrations WHERE name = '$name'")" = 1 ] && continue
  $PSQL -v ON_ERROR_STOP=1 < "$f"
  $PSQL -v ON_ERROR_STOP=1 -c "INSERT INTO applied_migrations (name) VALUES ('$name')"
done
