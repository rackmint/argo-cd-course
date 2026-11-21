#!/usr/bin/env bash
# Prints the initial admin password. Username is: admin
set -euo pipefail
kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d; echo
