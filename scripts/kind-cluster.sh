#!/usr/bin/env bash
# Create a throwaway local Kubernetes cluster with kind (optional).
set -euo pipefail
kind create cluster --name argocd-course
kubectl cluster-info --context kind-argocd-course
