#!/usr/bin/env bash
set -Eeuo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
require docker
docker compose version >/dev/null
if [[ ! -f .env ]]; then cp .env.example .env; printf 'Created .env; replace local-only passwords before shared use.\n'; fi
printf 'InfraRelay prerequisites are ready. Run make compose-up.\n'
