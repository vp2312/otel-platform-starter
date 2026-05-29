# otel-platform-starter

> A self-service Kubernetes observability platform: deploy once, annotate your workload, and get metrics, traces, and logs wired automatically — with GitOps delivery, codified SLOs, and a custom Go operator.

[![CI](https://github.com/vp2312/otel-platform-starter/actions/workflows/demo-service.yml/badge.svg)](https://github.com/vp2312/otel-platform-starter/actions)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

---

## Problem

Every microservice team shouldn't need to manually configure Prometheus scraping, OTEL collector pipelines, and Grafana datasources. This project packages that wiring into a **shared platform** with opt-in via a single `TelemetryPolicy` custom resource.

---

## Architecture

<!-- TODO (Phase 11): embed architecture diagram from docs/architecture/ -->

```
services/demo-service/   → Go app with OTEL SDK  →  OTEL Collector
platform-charts/         → Helm umbrella chart    →  Prometheus + Tempo + Loki + Grafana
cluster-gitops/          → Argo CD Applications  →  cluster desired state
terraform/               → IaC                   →  cluster provisioning
slos/                    → Sloth SLOs             →  PrometheusRules + burn-rate alerts
```

---

## Prerequisites

Install the following CLIs before running `make setup`. All binaries should be on your `$PATH`.

| Tool | Version used | Install |
|------|-------------|---------|
| Docker | 24+ | [docs.docker.com/engine/install](https://docs.docker.com/engine/install/) |
| kubectl | 1.29+ | `curl -LO "https://dl.k8s.io/release/$(curl -sL https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl" && chmod +x kubectl && mv kubectl ~/.local/bin/` |
| kind | 0.23+ | `go install sigs.k8s.io/kind@latest` |
| helm | 3.14+ | `curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 \| bash` |
| Terraform | 1.8+ | [developer.hashicorp.com/terraform/install](https://developer.hashicorp.com/terraform/install) |
| Go | 1.22+ | [go.dev/dl](https://go.dev/dl/) |
| golangci-lint | 1.57+ | `curl -sSfL https://raw.githubusercontent.com/golangci/golangci-lint/master/install.sh \| sh -s -- -b ~/.local/bin` |
| gitleaks | 8.18+ | Download from [github.com/gitleaks/gitleaks/releases](https://github.com/gitleaks/gitleaks/releases) → `chmod +x && mv gitleaks ~/.local/bin/` |
| gh (GitHub CLI) | 2.49+ | Download from [github.com/cli/cli/releases](https://github.com/cli/cli/releases) → `chmod +x && mv gh ~/.local/bin/` |
| argocd CLI | 2.10+ | Download from [github.com/argoproj/argo-cd/releases](https://github.com/argoproj/argo-cd/releases) → `chmod +x && mv argocd ~/.local/bin/` |
| kubebuilder | 3.14+ | Download from [github.com/kubernetes-sigs/kubebuilder/releases](https://github.com/kubernetes-sigs/kubebuilder/releases) → `chmod +x && mv kubebuilder ~/.local/bin/` |
| pre-commit | 3.7+ | `pip install pre-commit` |
| Node.js + npm | 20+ | [nodejs.org](https://nodejs.org/) — required for `commitlint` |

> Tested on Rocky Linux 9 (WSL2). For macOS, prefer `brew install` equivalents.

---

## Quick start

```bash
# 1. Install project npm deps (commitlint) + git hooks, then verify all CLIs
make setup

# 2. Create local kind cluster + deploy platform
make up

# 3. Port-forward Grafana (Phase 1+)
kubectl port-forward -n observability svc/grafana 3000:80
```

> **Note:** `make up` requires Docker to be running. The full stack comes up in Phase 1.
> `make setup` installs git hooks and **checks** for CLIs — it does not install them. See Prerequisites above.

---

## Tech stack

| Layer | Tool | Alternative |
|-------|------|-------------|
| Packaging | Helm (umbrella + subcharts) | Kustomize |
| Metrics + dashboards | kube-prometheus-stack | VictoriaMetrics |
| Tracing | Tempo | Jaeger |
| Logs | Loki | ELK / OpenSearch |
| Telemetry pipeline | OTEL Collector (distroless) | Fluent Bit |
| GitOps | Argo CD (App-of-Apps) | Flux CD |
| Secrets | ESO + Sealed Secrets | SOPS / Vault |
| IaC | Terraform | OpenTofu / Pulumi |
| Operator framework | Kubebuilder (controller-runtime) | Operator SDK |
| SLOs | Sloth (multi-window burn-rate) | Pyrra |
| CI | GitHub Actions (OIDC) | GitLab CI |

---

## GitOps flow

<!-- TODO (Phase 5): describe App-of-Apps bootstrap and env promotion flow -->

---

## Observability setup

<!-- TODO (Phase 1–2): describe Collector pipeline, Grafana datasources, trace/metric/log correlation -->

---

## Roadmap / phases

| Phase | Scope | Status |
|-------|-------|--------|
| 0 | Bootstrap + repo hygiene | ✅ In progress |
| 1 | Umbrella Helm chart (observability stack) | 🔲 Pending |
| 2 | Demo service with OTEL instrumentation | 🔲 Pending |
| 3 | Terraform-driven cluster bring-up | 🔲 Pending |
| 4 | Basic Argo CD GitOps | 🔲 Pending |
| 5 | GitOps depth (App-of-Apps, env overlays) | 🔲 Pending |
| 6 | Secrets (ESO + Sealed Secrets) | 🔲 Pending |
| 7 | Go Operator + TelemetryPolicy CRD | 🔲 Pending |
| 8 | SLOs + multi-window burn-rate alerts | 🔲 Pending |
| 9 | CI hardening + supply chain | 🔲 Pending |

---

## Numbers

<!-- TODO (Phase 11): image size delta, CVE delta, p95 trace latency, SLO burn-rate screenshot -->

---

## Contributing

This is a personal portfolio project. Issues and discussions are welcome.
See [CHANGELOG.md](CHANGELOG.md) for release history.
