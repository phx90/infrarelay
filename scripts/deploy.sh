#!/usr/bin/env bash
set -Eeuo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
require docker; require kind; require kubectl; require helm
cluster="${1:-infrarelay}"
docker build -t infrarelay-api:local .
kind load docker-image infrarelay-api:local --name "$cluster"
kubectl create namespace infrarelay --dry-run=client -o yaml | kubectl apply -f -
kubectl -n infrarelay create secret generic infrarelay-secrets --from-literal=DATABASE_PASSWORD="${DATABASE_PASSWORD:-local-kind-only}" --from-literal=POSTGRES_PASSWORD="${POSTGRES_PASSWORD:-local-kind-only}" --dry-run=client -o yaml | kubectl apply -f -
helm upgrade --install infrarelay helm/infrarelay -n infrarelay -f helm/infrarelay/values-development.yaml --wait --timeout 5m
