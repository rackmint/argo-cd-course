# 07 · Configure Multi-Cluster with Argo CD

Requires two extra clusters whose contexts appear in your kubeconfig.

1. Edit `register-clusters.sh` if your context names differ, then run it.
2. Copy each cluster's API server address from `argocd cluster list` into
   `destination.server` in `application-staging.yaml` and `application-production.yaml`.
3. Apply them (they reuse the Kustomize overlays from guide 06):

```bash
kubectl apply -f 07-multi-cluster/application-staging.yaml
kubectl apply -f 07-multi-cluster/application-production.yaml
argocd app list
```

Using local kind clusters? Argo CD runs inside a container, so `localhost` addresses won't work.
Use the address Argo CD reports in `argocd cluster list`, and see the kind docs on
multi-cluster networking if a sync can't reach the cluster.
