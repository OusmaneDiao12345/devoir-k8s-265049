#!/usr/bin/env bash
set -euo pipefail
read -rsp "Mot de passe PostgreSQL : " PGPASS
echo
kubectl -n "$NS" create secret generic db-secret \
  --from-literal=POSTGRES_USER=isi \
  --from-literal=POSTGRES_PASSWORD="$PGPASS" \
  --from-literal=POSTGRES_DB="$DB_NAME" \
  --dry-run=client -o yaml | kubectl apply -f -
