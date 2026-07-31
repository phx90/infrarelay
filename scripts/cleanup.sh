#!/usr/bin/env bash
set -Eeuo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
require docker
docker compose -f compose.yaml -f compose.observability.yaml down
