# 04 · Control Sync Behavior

Four versions of the `webapp-dev` application from guide 03, each adding one switch.
Apply them in order (each `kubectl apply` replaces the previous policy):

| File | Behavior |
|------|----------|
| `application-1-manual.yaml` | Detects drift, never applies by itself |
| `application-2-automated.yaml` | Applies Git changes automatically |
| `application-3-prune.yaml` | ...and deletes resources removed from Git |
| `application-4-self-heal.yaml` | ...and reverts manual changes in the cluster |

## Try it

```bash
# Prune: rename the Deployment in 03-first-application/dev/deployment.yaml
# from `webapp` to `webapp-v2`, commit and push.

# Self-heal: make a change Git doesn't know about
kubectl scale deployment webapp-v2 -n webapp --replicas=5
kubectl get pods -n webapp -w
```

## Roll back

```bash
argocd app history webapp-dev
argocd app set webapp-dev --sync-policy none     # rollback needs auto-sync off
argocd app rollback webapp-dev <ID>
```

The durable fix is a `git revert` of the bad commit; then re-apply
`application-4-self-heal.yaml` to turn automation back on.
