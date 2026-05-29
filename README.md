# otel-platform-starter

> A self-service Kubernetes observability platform: deploy once, annotate your workload, and get metrics, traces, and logs wired automatically — with GitOps delivery, codified SLOs, and a custom Go operator.

[![CI](https://github.com/vivepath/otel-platform-starter/actions/workflows/demo-service.yml/badge.svg)](https://github.com/vivepath/otel-platform-starter/actions)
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

## Quick start

```bash
# 1. Install hooks and verify CLIs
make setup

# 2. Create local kind cluster + deploy platform
make up

# 3. Port-forward Grafana (Phase 1+)
kubectl port-forward -n observability svc/grafana 3000:80
```

> **Note:** `make up` requires Docker to be running. The full stack comes up in Phase 1.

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
