#!/usr/bin/env bash
set -Eeuo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
require npm
(cd app && npm ci && npm run lint && npm run format:check && npm run test:cov && npm run build)
if command -v docker >/dev/null 2>&1; then docker compose -f compose.yaml -f compose.observability.yaml config --quiet; docker build -t infrarelay-api:validate .; else printf 'skip: docker unavailable\n'; fi
if command -v helm >/dev/null 2>&1; then helm lint helm/infrarelay -f helm/infrarelay/values-development.yaml; else printf 'skip: helm unavailable\n'; fi
if command -v terraform >/dev/null 2>&1; then terraform fmt -check -recursive terraform; terraform -chdir=terraform/environments/development init -backend=false; terraform -chdir=terraform/environments/development validate; else printf 'skip: terraform unavailable\n'; fi
