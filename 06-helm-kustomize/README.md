# 06 · Helm Charts and Kustomize Overlays per Environment

One branch, one folder per environment.

```text
06-helm-kustomize/
├── kustomize/
│   ├── base/                 shared Deployment + Service
│   └── overlays/dev, prod/   namespace, replicas, ConfigMap values
├── helm/webapp/              the same app as a chart
│   ├── values.yaml, values-dev.yaml, values-prod.yaml
│   └── templates/
└── applications/             one Argo CD Application per environment
```

> **Name clash:** `kustomize-dev.yaml` / `kustomize-prod.yaml` reuse the names `webapp-dev` and
> `webapp-prod` from earlier guides. Run `./scripts/cleanup.sh` first (or delete those apps).

## Kustomize

```bash
kubectl apply -f 06-helm-kustomize/applications/kustomize-dev.yaml
kubectl apply -f 06-helm-kustomize/applications/kustomize-prod.yaml   # manual: sync it yourself
argocd app sync webapp-prod
```

Preview locally: `kubectl kustomize 06-helm-kustomize/kustomize/overlays/dev`

## Helm

```bash
kubectl apply -f 06-helm-kustomize/applications/helm-dev.yaml
kubectl apply -f 06-helm-kustomize/applications/helm-prod.yaml
```

Preview locally (optional, needs the helm CLI):
`helm template webapp 06-helm-kustomize/helm/webapp -f 06-helm-kustomize/helm/webapp/values-dev.yaml`

## The ConfigMap rollout trap

Change `HEADER` / `header` in one environment, push, and check what the Pods see:

```bash
kubectl exec -n webapp-dev deploy/webapp -- printenv HEADER         # Kustomize
kubectl exec -n webapp-helm-dev deploy/webapp -- printenv HEADER    # Helm
```

- **Kustomize** hashes generated ConfigMap names, so a change rolls the Pods. The old ConfigMap
  is pruned (that's why the dev app has `prune: true`).
- **Helm** updates the ConfigMap in place. With `configChecksum: false` in
  `helm/webapp/values.yaml` the Pods keep the old value. With the default `true`, the checksum
  annotation in `templates/deployment.yaml` rolls them.

## Promote dev to prod

```bash
cd 06-helm-kustomize/kustomize/overlays/dev
kustomize edit set image nginx=nginx:1.26      # requires the kustomize CLI
```

Commit, let dev sync, verify, then make the same change in `overlays/prod` and sync manually.
