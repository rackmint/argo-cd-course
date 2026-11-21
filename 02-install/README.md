# 02 · Install Argo CD and Sign In

Nothing to apply from this folder. Use the helper scripts from the repo root:

```bash
./scripts/kind-cluster.sh      # optional: local cluster with kind
./scripts/install-argocd.sh    # create namespace + install + wait
./scripts/port-forward.sh      # leave running in its own terminal
./scripts/admin-password.sh    # username is "admin"
```

Then open https://localhost:8080 and sign in.

Before using this beyond a local experiment: change the admin password, delete the
`argocd-initial-admin-secret`, and expose Argo CD with a real TLS certificate.
