# 05 · Manage Applications with the Argo CD CLI

```bash
./scripts/port-forward.sh        # terminal 1
./scripts/login.sh               # terminal 2
./05-cli/create-app.sh

argocd app list
argocd app get webapp-prod
argocd app diff webapp-prod
argocd app sync webapp-prod
argocd app wait webapp-prod --health

argocd app history webapp-prod
argocd app rollback webapp-prod <ID>
argocd app logs webapp-prod

argocd app set webapp-prod --sync-policy automated --auto-prune --self-heal
argocd app delete webapp-prod
```

The app is created as **manual**, so it starts `OutOfSync` / `Missing` until you sync it.
