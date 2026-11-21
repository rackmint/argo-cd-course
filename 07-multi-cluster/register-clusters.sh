#!/usr/bin/env bash
# Guide: "Configure Multi-Cluster with Argo CD"
# Registers extra clusters with Argo CD. The names are kubectl CONTEXT names from your kubeconfig
# (see: kubectl config get-contexts). Requires ./scripts/login.sh first.
set -euo pipefail

argocd cluster add staging-cluster
argocd cluster add production-cluster

argocd cluster list   # note each cluster's API server address
