## otel-platform-starter — top-level Makefile
## Run `make help` to list all targets.

CLUSTER_NAME   ?= otel-platform
KIND_CONFIG    ?= kind.yaml
NAMESPACE      ?= observability

.PHONY: help setup up down lint test deploy

# Auto-generate help from ## comments
help:
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-18s\033[0m %s\n", $$1, $$2}'

setup: ## Install git hooks (pre-commit) and verify all CLIs are on PATH
	@echo "→ Installing pre-commit hooks…"
	pre-commit install
	pre-commit install --hook-type commit-msg
	@echo "→ Verifying CLIs…"
	@for tool in docker kubectl kind helm terraform go golangci-lint argocd kubebuilder gitleaks gh; do \
		if command -v $$tool >/dev/null 2>&1; then \
			echo "  ✓ $$tool"; \
		else \
			echo "  ✗ $$tool — NOT FOUND"; \
		fi; \
	done
	@echo "→ Setup complete."

up: ## Create the local kind cluster
	@echo "→ Bringing up kind cluster '$(CLUSTER_NAME)'…"
	./scripts/kind-up.sh
	@echo "→ Cluster ready:"
	kubectl get nodes

down: ## Destroy the local kind cluster
	@echo "→ Tearing down kind cluster '$(CLUSTER_NAME)'…"
	./scripts/kind-down.sh

lint: ## Run all pre-commit linters against every file
	pre-commit run --all-files

test: ## Placeholder — runs per-component test targets
	@echo "→ No top-level tests yet; run per-component (e.g. make -C services/demo-service test)"

deploy: ## Placeholder — apply ArgoCD root app (Phase 4+)
	@echo "→ Not yet wired — implement in Phase 4"
