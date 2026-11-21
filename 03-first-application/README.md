# 03 · Deploy Your First Application with a Declarative Manifest

```bash
kubectl apply -f 03-first-application/application.yaml
kubectl get all -n webapp
```

Then edit `dev/deployment.yaml` (change `nginx:1.25` to `nginx:1.26`), commit, push,
and click **Refresh** in the UI (or wait up to three minutes) to watch the sync.

```bash
kubectl get deploy webapp -n webapp \
  -o jsonpath='{.spec.template.spec.containers[0].image}'; echo
```

> The Argo CD must be able to read your fork. Make sure you ran
> `./scripts/set-repo-url.sh` and pushed the change first.
