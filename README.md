# eks-platform-gitops

Desired state for the Project 1 platform. ArgoCD watches this repo; nothing is applied by hand.

| Path | Contains |
|---|---|
| `bootstrap/` | Root ArgoCD Application (app-of-apps), applied once by Terraform |
| `platform/` | Add-on Applications: LB Controller, ExternalDNS, Gateway, kube-prometheus-stack, External Secrets, Argo Rollouts |
| `charts/online-boutique/` | Your reusable Helm chart (written by hand in M1) |
| `apps/online-boutique/` | Per-service values; `values-kind.yaml` (offline) and `values-eks.yaml` (cloud) |
| `argocd/` | Application manifests per environment; `kind/` now, `eks/` in M4 |

**Write access:** you, plus the CI GitHub App, which may only change image tags under `apps/`.
