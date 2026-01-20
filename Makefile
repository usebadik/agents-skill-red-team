# Multi-Role Red Team Agent Skills Makefile
# Automation for setup, testing, and operations

# Configuration
PROJECT_ROOT := $(shell pwd)
SCRIPTS_DIR := $(PROJECT_ROOT)/scripts
OUTPUT_DIR := ~/redteam

.PHONY: all setup install test clean help

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Targets:'
	@grep -E '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

# --- Setup & Installation ---

setup: ## Initial setup (creates directories, configs)
	@echo "Setting up Kali environment..."
	@bash $(SCRIPTS_DIR)/setup/setup-kali.sh
	@echo "Setting up Claude CLI..."
	@bash $(SCRIPTS_DIR)/setup/setup-claude-cli.sh

install: ## Install dependencies
	@echo "Installing dependencies..."
	@sudo bash $(SCRIPTS_DIR)/setup/install-deps.sh

# --- Role Operations ---

recon: ## Run basic reconnaissance (Usage: make recon TARGET=example.com)
ifndef TARGET
	@echo "Error: TARGET is undefined. Usage: make recon TARGET=example.com"
	@exit 1
endif
	@echo "Starting recon on $(TARGET)..."
	@bash $(SCRIPTS_DIR)/roles/recon/service-fingerprint.sh $(TARGET)
	@bash $(SCRIPTS_DIR)/roles/recon/generate-report.sh $(TARGET)

verify-scope: ## Verify if target is in scope (Usage: make verify-scope TARGET=ip)
ifndef TARGET
	@echo "Error: TARGET is undefined."
	@exit 1
endif
	@bash $(SCRIPTS_DIR)/utils/ip-check.sh $(TARGET)

status: ## Check operation status
	@bash $(SCRIPTS_DIR)/roles/orchestrator/status-check.sh

timeline: ## Generate operation timeline
	@bash $(SCRIPTS_DIR)/roles/orchestrator/generate-timeline.sh

report: ## Generate final report code
	@bash $(SCRIPTS_DIR)/roles/orchestrator/final-report.sh "$(CLIENT)"

# --- Utilities ---

clean: ## Clean workspace artifacts/logs
	@echo "Cleaning up $(OUTPUT_DIR)/loot..."
	@rm -rf $(OUTPUT_DIR)/loot/*
	@echo "Cleaning up $(OUTPUT_DIR)/reports..."
	@rm -rf $(OUTPUT_DIR)/reports/*

lint: ## Lint all shell scripts
	@echo "Running shellcheck..."
	@find $(SCRIPTS_DIR) -name "*.sh" -exec shellcheck {} +

test: ## Run verification checks
	@echo "Verifying environment..."
	@bash $(SCRIPTS_DIR)/setup/install-deps.sh verify_only
