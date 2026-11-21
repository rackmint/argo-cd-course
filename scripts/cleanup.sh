#!/usr/bin/env bash
# Deletes every Application created by this course (and their resources),
# so you can start a later guide from a clean slate. Requires ./scripts/login.sh first.
set -uo pipefail

APPS=(webapp-dev webapp-prod webapp-helm-dev webapp-helm-prod webapp-staging webapp-production)
for app in "${APPS[@]}"; do
  if argocd app get "$app" >/dev/null 2>&1; then
    echo "Deleting application $app ..."
    argocd app delete "$app" --yes
  fi
done

kubectl delete namespace webapp webapp-dev webapp-prod webapp-helm-dev webapp-helm-prod --ignore-not-found
echo "Done. Argo CD itself is untouched."
