#!/usr/bin/env bash
set -Eeuo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
require kind
cluster="${1:-infrarelay}"
kind get clusters | grep -qx "$cluster" || { printf 'Cluster %s does not exist.\n' "$cluster"; exit 0; }
kind delete cluster --name "$cluster"
