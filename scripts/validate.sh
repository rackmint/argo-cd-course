#!/usr/bin/env bash
# Offline sanity checks for maintainers: renders the Kustomize overlays and Helm chart.
set -euo pipefail
cd "$(dirname "$0")/.."

for env in dev prod; do
  echo "== kustomize overlays/$env"
  kubectl kustomize "06-helm-kustomize/kustomize/overlays/$env" >/dev/null
done

if command -v helm >/dev/null; then
  for env in dev prod; do
    echo "== helm template values-$env.yaml"
    helm template webapp 06-helm-kustomize/helm/webapp -f "06-helm-kustomize/helm/webapp/values-$env.yaml" >/dev/null
  done
else
  echo "helm not installed - skipping chart rendering"
fi
echo "OK"
