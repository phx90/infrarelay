#!/usr/bin/env bash
set -Eeuo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
require kind; require kubectl
cluster="${1:-infrarelay}"
if kind get clusters | grep -qx "$cluster"; then printf 'Kind cluster %s already exists.\n' "$cluster"; exit 0; fi
kind create cluster --name "$cluster"
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.11.3/deploy/static/provider/kind/deploy.yaml
kubectl wait --namespace ingress-nginx --for=condition=Available deployment/ingress-nginx-controller --timeout=180s
