SHELL := /usr/bin/env bash
.DEFAULT_GOAL := help
.PHONY: help setup dev build test lint compose-up compose-down logs k8s-create k8s-deploy k8s-status k8s-destroy helm-lint terraform-fmt terraform-validate security-scan validate clean
help:
	@awk 'BEGIN {FS = ":.*## "}; /^[a-zA-Z_-]+:.*## / {printf "%-22s %s\n", $$1, $$2}' $(MAKEFILE_LIST)
setup: ## Check prerequisites and create .env
	@./scripts/setup.sh
dev: ## Run the API locally with npm
	@cd app && npm run start:dev
build: ## Build the TypeScript application
	@cd app && npm run build
test: ## Run unit and integration tests with coverage
	@cd app && npm run test:cov
lint: ## Run lint and formatting checks
	@cd app && npm run lint && npm run format:check
compose-up: ## Start application and observability stack
	@docker compose -f compose.yaml -f compose.observability.yaml up -d --build
compose-down: ## Stop the local stack
	@docker compose -f compose.yaml -f compose.observability.yaml down
logs: ## Follow local stack logs
	@docker compose -f compose.yaml -f compose.observability.yaml logs -f
k8s-create: ## Create the local Kind cluster
	@./scripts/kind-create.sh
k8s-deploy: ## Build, load and deploy with Helm
	@./scripts/deploy.sh
k8s-status: ## Show Kubernetes workload status
	@kubectl get all,ingress,hpa,pdb -n infrarelay
k8s-destroy: ## Delete only the named local Kind cluster
	@./scripts/kind-destroy.sh
helm-lint: ## Lint the Helm chart
	@helm lint helm/infrarelay -f helm/infrarelay/values-development.yaml
terraform-fmt: ## Check Terraform formatting
	@terraform fmt -check -recursive terraform
terraform-validate: ## Initialize without backend and validate
	@terraform -chdir=terraform/environments/development init -backend=false && terraform -chdir=terraform/environments/development validate
security-scan: ## Scan files and image with Trivy
	@trivy fs --exit-code 1 --severity HIGH,CRITICAL .
validate: ## Run every locally available validation
	@./scripts/validate.sh
clean: ## Stop containers; preserve named volumes
	@./scripts/cleanup.sh
