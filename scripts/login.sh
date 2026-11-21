#!/usr/bin/env bash
# Guide: "Manage Applications with the Argo CD CLI"
# Logs the argocd CLI in through the port-forward (./scripts/port-forward.sh must be running).
# --insecure skips certificate verification: fine locally, never for a real installation.
set -euo pipefail
PASSWORD="${ARGOCD_PASSWORD:-$(kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d)}"
argocd login localhost:8080 --username admin --password "$PASSWORD" --insecure
