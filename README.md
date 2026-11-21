# Argo CD Course:

Hands-on examples for the **Argo CD** course at **https://rackmint.com/learn/argo-cd/**.

The course teaches GitOps delivery to Kubernetes with Argo CD, from installing it to managing
applications across environments and clusters. This repository contains every manifest, chart,
and script used in the guides, so you can run each example yourself instead of copying snippets
from the page. Read the guide first; use this repo to follow along.

## What's inside

| Folder | Course guide | What you'll run |
|--------|--------------|-----------------|
| [`02-install`](02-install) | Install Argo CD and Sign In | Install, port-forward, admin password |
| [`03-first-application`](03-first-application) | Deploy Your First Application with a Declarative Manifest | An `Application` plus a sample app (`dev/`) |
| [`04-sync-policies`](04-sync-policies) | Control Sync Behavior: Auto-Sync, Prune, Self-Heal, and Rollback | Four sync-policy variants of the same app |
| [`05-cli`](05-cli) | Manage Applications with the Argo CD CLI | CLI create script and a `prod/` app |
| [`06-helm-kustomize`](06-helm-kustomize) | Deploy Helm Charts and Kustomize Overlays per Environment | Kustomize base/overlays, Helm chart, per-environment Applications |
| [`07-multi-cluster`](07-multi-cluster) | Configure Multi-Cluster with Argo CD | Cluster registration and per-cluster Applications |
| [`scripts`](scripts) | (all) | Helpers: install, login, cleanup, set your repo URL |

The "Push vs Pull" guide is conceptual and has no hands-on files.

## Prerequisites

- A Kubernetes cluster you can freely experiment on. A local [kind](https://kind.sigs.k8s.io/)
  or [minikube](https://minikube.sigs.k8s.io/) cluster is ideal (`scripts/kind-cluster.sh` creates one).
- [`kubectl`](https://kubernetes.io/docs/tasks/tools/) configured for that cluster
- The [`argocd` CLI](https://github.com/argoproj/argo-cd/releases) (`brew install argocd` on macOS)
- `git`, and a GitHub (or other Git host) account
- Optional: `helm` and `kustomize`, only for previewing renders locally. Argo CD renders both itself.

## Quick start

### 1. Fork this repository, then clone your fork

Argo CD pulls from Git, and the course has you edit files and push them to see syncs happen, so
you need a repository you can push to. **Fork it; don't just clone it.**

```bash
git clone https://github.com/<you>/argo-cd-course.git
cd argo-cd-course
```

Keep the fork public (or add credentials under **Settings → Repositories** in the Argo CD UI).

### 2. Point the manifests at your fork

The manifests ship with a placeholder repository URL. Replace it everywhere, then push:

```bash
./scripts/set-repo-url.sh https://github.com/<you>/argo-cd-course.git
git commit -am "Use my repo URL" && git push
```

### 3. Install Argo CD and sign in

```bash
./scripts/install-argocd.sh
./scripts/port-forward.sh        # leave running in a separate terminal
./scripts/admin-password.sh      # username: admin
```

Open https://localhost:8080 (accept the self-signed certificate warning).

### 4. Follow the course

Work through the guides in order, using the matching folder's README for the exact commands.
Start with [`03-first-application`](03-first-application):

```bash
kubectl apply -f 03-first-application/application.yaml
```

## Good to know

- **Paths differ from the guides.** The guides show a standalone `webapp-config` repository with
  folders like `dev/` and `prod/`. Here, everything lives in one repository, so Application paths are
  prefixed (for example `03-first-application/dev`). The manifests already account for this.
- **Application names are reused.** Several guides use `webapp-dev` and `webapp-prod`. Before
  starting a new guide, run `./scripts/cleanup.sh` (after `./scripts/login.sh`) to remove them.
- **Pinned versions.** Examples use `nginx:1.25` so the course's image bump to `1.26` is a visible change.
- **Argo CD versions change.** Check the `apiVersion` fields and the install command against the
  [official Argo CD docs](https://argo-cd.readthedocs.io/) if something doesn't apply cleanly.
- **Local only.** `--insecure` login, port-forwarding, and the initial admin password are for
  experiments. Don't use them for a real installation.

## Cleaning up

```bash
./scripts/login.sh && ./scripts/cleanup.sh     # remove course applications and namespaces
kind delete cluster --name argocd-course       # if you used the kind helper
```

## Repository layout

```text
.
├── 02-install/
├── 03-first-application/   application.yaml + dev/
├── 04-sync-policies/       application-{1..4}-*.yaml
├── 05-cli/                 create-app.sh + prod/
├── 06-helm-kustomize/      kustomize/ + helm/ + applications/
├── 07-multi-cluster/
└── scripts/
```

## Feedback

Found a mistake or something that doesn't work? Open an issue or pull request, or send feedback
through the course at https://rackmint.com/learn/argo-cd/.

## License

[MIT](LICENSE)
