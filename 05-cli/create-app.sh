#!/usr/bin/env bash
# Guide: "Manage Applications with the Argo CD CLI"
# Creates the webapp-prod application from flags instead of a manifest.
# Requires: ./scripts/port-forward.sh running and ./scripts/login.sh done.
set -euo pipefail

REPO_URL="${REPO_URL:-https://github.com/YOUR-GITHUB-USER/argo-cd-course.git}"

argocd app create webapp-prod \
  --repo "$REPO_URL" \
  --path 05-cli/prod \
  --dest-server https://kubernetes.default.svc \
  --dest-namespace webapp-prod \
  --sync-option CreateNamespace=true
