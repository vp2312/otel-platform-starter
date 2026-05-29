#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${CLUSTER_NAME:-otel-platform}"
KIND_CONFIG="${KIND_CONFIG:-kind.yaml}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

echo "→ Creating kind cluster '${CLUSTER_NAME}' using config '${KIND_CONFIG}'…"

if kind get clusters 2>/dev/null | grep -q "^${CLUSTER_NAME}$"; then
  echo "  Cluster '${CLUSTER_NAME}' already exists — skipping create."
else
  kind create cluster --name "${CLUSTER_NAME}" --config "${REPO_ROOT}/${KIND_CONFIG}"
fi

echo "→ Setting kubectl context to kind-${CLUSTER_NAME}…"
kubectl cluster-info --context "kind-${CLUSTER_NAME}"
echo ""
echo "→ Nodes:"
kubectl get nodes --context "kind-${CLUSTER_NAME}"
