.PHONY: help setup install-tools verify-deps clean test lint
.DEFAULT_GOAL := help

# Colors
GREEN  := $(shell tput -Txterm setaf 2)
YELLOW := $(shell tput -Txterm setaf 3)
WHITE  := $(shell tput -Txterm setaf 7)
RESET  := $(shell tput -Txterm sgr0)

##@ General

help: ## Display this help
	@awk 'BEGIN {FS = ":.*##"; printf "\nUsage:\n  make \033[36m<target>\033[0m\n"} /^[a-zA-Z_-]+:.*?##/ { printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2 } /^##@/ { printf "\n\033[1m%s\033[0m\n", substr($$0, 5) } ' $(MAKEFILE_LIST)

##@ Environment Setup

setup: install-tools setup-kali setup-claude ## Full environment setup (requires root)
	@echo "${GREEN}✓ Environment setup complete${RESET}"

install-tools: ## Install required Red Team tools
	@echo "${YELLOW}Installing dependencies...${RESET}"
	@sudo bash scripts/setup/install-deps.sh

setup-kali: ## Configure Kali Linux environment
	@echo "${YELLOW}Configuring Kali environment...${RESET}"
	@sudo bash scripts/setup/setup-kali.sh

setup-claude: ## Setup Claude Code CLI
	@echo "${YELLOW}Setting up Claude CLI...${RESET}"
	@bash scripts/setup/setup-claude-cli.sh

verify-deps: ## Verify tool installations
	@echo "${YELLOW}Verifying dependencies...${RESET}"
	@bash scripts/utils/verify-tools.sh

##@ Role Operations

recon: ## Run reconnaissance (Usage: make recon TARGET=example.com)
	@echo "${YELLOW}Starting reconnaissance on ${TARGET}...${RESET}"
	@bash scripts/roles/recon/recon-orchestrator.sh ${TARGET}

initial-access: ## Initial access phase
	@echo "${YELLOW}Starting initial access phase...${RESET}"
	@bash scripts/roles/initial-access/init-access.sh

post-exploit: ## Post-exploitation phase
	@echo "${YELLOW}Starting post-exploitation...${RESET}"
	@bash scripts/roles/post-exploitation/post-exploit.sh

lateral-move: ## Lateral movement
	@echo "${YELLOW}Starting lateral movement...${RESET}"
	@bash scripts/roles/lateral-movement/lateral-move.sh

persist: ## Establish persistence
	@echo "${YELLOW}Establishing persistence...${RESET}"
	@bash scripts/roles/persistence/persist.sh

exfil: ## Data exfiltration
	@echo "${YELLOW}Starting exfiltration...${RESET}"
	@bash scripts/roles/exfiltration/exfil.sh

##@ Testing & Validation

test: ## Run all script tests
	@echo "${YELLOW}Running tests...${RESET}"
	@bash tests/run-tests.sh

test-recon: ## Test recon scripts only
	@bash tests/test-recon.sh

test-utils: ## Test utility scripts
	@bash tests/test-utils.sh

lint: ## Lint all shell scripts with shellcheck
	@echo "${YELLOW}Linting scripts...${RESET}"
	@find scripts -name "*.sh" -exec shellcheck {} +

##@ Reporting & Cleanup

report: ## Generate operation report
	@echo "${YELLOW}Generating report...${RESET}"
	@bash scripts/roles/orchestrator/generate-report.sh

clean: ## Clean temporary files and artifacts
	@echo "${YELLOW}Cleaning artifacts...${RESET}"
	@rm -rf ~/redteam/loot/*.tmp
	@rm -rf /tmp/redteam-*
	@echo "${GREEN}✓ Cleanup complete${RESET}"

archive: ## Archive operation data
	@echo "${YELLOW}Archiving operation data...${RESET}"
	@bash scripts/utils/archive-operation.sh

##@ Safety & Compliance

scope-check: ## Validate targets are in scope
	@echo "${YELLOW}Checking scope compliance...${RESET}"
	@bash scripts/roles/safety-guard/scope-check.sh

risk-assess: ## Assess operation risk
	@bash scripts/roles/safety-guard/risk-score.sh

emergency-stop: ## Emergency stop all operations
	@echo "${RED}!!! EMERGENCY STOP INITIATED !!!${RESET}"
	@bash scripts/roles/safety-guard/emergency-stop.sh

##@ Development

format: ## Format shell scripts
	@find scripts -name "*.sh" -exec shfmt -w {} +

check-secrets: ## Check for hardcoded secrets
	@echo "${YELLOW}Scanning for secrets...${RESET}"
	@grep -r -i -E "(password|api_key|secret|token).*=.*['\"]" scripts/ || echo "${GREEN}✓ No hardcoded secrets found${RESET}"

docs: ## Generate documentation
	@echo "${YELLOW}Generating documentation...${RESET}"
	@bash scripts/utils/generate-docs.sh

##@ CI/CD

ci: lint test ## Run CI checks
	@echo "${GREEN}✓ CI checks passed${RESET}"

validate: verify-deps lint ## Validate environment and code
	@echo "${GREEN}✓ Validation complete${RESET}"
