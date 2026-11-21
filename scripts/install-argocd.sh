#!/usr/bin/env bash
# Guide: "Install Argo CD and Sign In"
# Installs Argo CD into the current kubectl context and waits for it to be ready.
set -euo pipefail

echo "Installing Argo CD into context: $(kubectl config current-context)"
kubectl create namespace argocd --dry-run=client -o yaml | kubectl apply -f -

# Server-side apply: some bundled CRDs are too large for client-side apply.
# If this fails, check the Getting Started page for the command matching your version:
# https://argo-cd.readthedocs.io/en/stable/getting_started/
kubectl apply -n argocd --server-side --force-conflicts \
  -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

kubectl wait --for=condition=Ready pods --all -n argocd --timeout=300s
kubectl get pods -n argocd
echo
echo "Next: ./scripts/port-forward.sh   (leave it running), then ./scripts/admin-password.sh"
