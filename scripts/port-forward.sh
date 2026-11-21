#!/usr/bin/env bash
# Exposes the Argo CD API server / UI on https://localhost:8080 (local experiments only).
set -euo pipefail
echo "Argo CD UI: https://localhost:8080  (accept the self-signed certificate warning)"
kubectl port-forward svc/argocd-server -n argocd 8080:443
