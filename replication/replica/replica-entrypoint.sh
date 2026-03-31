#!/bin/bash
set -e

export PGDATA="${PGDATA:-/var/lib/postgresql/data}"
export PGPASSWORD="${REPLICATION_PASSWORD}"

if [ ! -s "$PGDATA/PG_VERSION" ]; then
  echo "Replica is empty. Creating base backup from primary..."

  rm -rf "${PGDATA:?}/"*

  until pg_basebackup \
    -h "${PRIMARY_HOST}" \
    -p "${PRIMARY_PORT}" \
    -D "${PGDATA}" \
    -U "${REPLICATION_USER}" \
    -Fp \
    -Xs \
    -P \
    -R
  do
    echo "Waiting for primary to become available..."
    sleep 3
  done

  chmod 0700 "$PGDATA"
  chown -R postgres:postgres "$PGDATA"
fi

echo "Starting replica..."
exec docker-entrypoint.sh postgres -c config_file=/etc/postgresql/postgresql.conf