# Scripts Directory

Operational scripts and tools for the Multi-Role Red Team Agent Repository.

---

## Overview

This directory contains executable scripts organized by:
- **Role** - Role-specific operational scripts
- **Setup** - Environment configuration scripts
- **Utils** - Shared utility functions
- **Templates** - Script templates for creating new tools

---

## Directory Structure

```
scripts/
├── setup/                    # Environment setup
│   ├── install-deps.sh      # Install Kali tools
│   ├── setup-kali.sh        # Kali-specific configuration
│   └── setup-claude-cli.sh  # Claude Code CLI setup
├── roles/                    # Role-specific scripts
│   ├── recon/
│   ├── initial-access/
│   ├── post-exploitation/
│   ├── lateral-movement/
│   ├── persistence/
│   ├── exfiltration/
│   ├── orchestrator/
│   └── safety-guard/
├── utils/                    # Shared utilities
│   ├── logger.sh            # Standardized logging
│   └── validate-scope.sh    # Scope validation
└── templates/               # Script templates
    └── role-script-template.sh
```

---

## Quick Start

### Initial Setup

```bash
# Full environment setup (requires root)
make setup

# Or run individually:
sudo bash scripts/setup/install-deps.sh
sudo bash scripts/setup/setup-kali.sh
bash scripts/setup/setup-claude-cli.sh
```

### Using Scripts

```bash
# Run reconnaissance
make recon TARGET=example.com

# Or directly:
bash scripts/roles/recon/port-scan.sh --target example.com
```

---

## Script Standards

All scripts follow these conventions:

### 1. Header Format
```bash
#!/usr/bin/env bash
# Script: [Name]
# Role: [role-name]
# MITRE ATT&CK: [Technique ID]
# Description: [Purpose]
```

### 2. Required Features
- ✅ Error handling (`set -euo pipefail`)
- ✅ Logging via `utils/logger.sh`
- ✅ Scope validation via `utils/validate-scope.sh`
- ✅ Help text (`--help`)
- ✅ Dry-run mode (`--dry-run`)
- ✅ Cleanup function
- ✅ Exit codes (0=success, 1=error)

### 3. MITRE ATT&CK Mapping
Every script must document its MITRE ATT&CK technique.

---

## Utilities

### Logger (`utils/logger.sh`)

Standardized logging with levels and colors:

```bash
source scripts/utils/logger.sh

log_debug "Debug message"
log_info "Info message"
log_warn "Warning message"
log_error "Error message"
log_critical "Critical error - exits script"

# Execute command with logging
log_exec nmap -sV example.com
```

Log levels:
- `DEBUG` - Detailed diagnostic information
- `INFO` - General informational messages
- `WARN` - Warning messages
- `ERROR` - Error messages
- `CRITICAL` - Critical errors (exits)

Logs written to: `~/redteam/logs/redteam-YYYYMMDD.log`

### Scope Validator (`utils/validate-scope.sh`)

Validates targets against authorized scope:

```bash
source scripts/utils/validate-scope.sh

# Validate single target
if validate_target "example.com"; then
    echo "Target is in scope"
fi

# Validate multiple targets
validate_targets "example.com" "192.168.1.0/24"
```

Scope file location: `~/redteam/scope.txt`

---

## Creating New Scripts

Use the template:

```bash
cp scripts/templates/role-script-template.sh scripts/roles/recon/my-script.sh
chmod +x scripts/roles/recon/my-script.sh

# Edit the script:
# 1. Update ROLE, MITRE_TECHNIQUE
# 2. Implement execute() function
# 3. Add dependencies to check_dependencies()
```

---

## Safety & Compliance

### Scope Validation

ALL scripts MUST validate targets before execution:

```bash
source scripts/utils/validate-scope.sh
validate_target "$TARGET" || exit 1
```

### Approval Workflow

High-risk scripts require approval:

```bash
REQUIRES_APPROVAL=true  # Set in configuration section

# Approval requested automatically in main()
```

### Logging

All actions are logged for audit purposes:
- Command execution
- Scope validations
- Approval decisions
- Errors and failures

---

## Makefile Integration

Scripts are integrated with Make targets:

```makefile
make recon TARGET=example.com    # Reconnaissance
make initial-access              # Initial access
make post-exploit                # Post-exploitation
make scope-check                 # Validate scope
make emergency-stop              # Emergency shutdown
```

See `Makefile` for all targets.

---

## Environment Variables

- `LOG_LEVEL` - Set logging level (0-4)
- `LOG_DIR` - Log directory (default: `~/redteam/logs`)
- `SCOPE_FILE` - Scope file location (default: `~/redteam/scope.txt`)
- `ANTHROPIC_API_KEY` - Claude API key

---

## Testing

Lint scripts with shellcheck:

```bash
make lint
```

Run tests:

```bash
make test
```

---

## Related Documentation

- **[../README.md](../README.md)** - Repository overview
- **[../AGENTS.md](../AGENTS.md)** - Role specifications
- **[../Makefile](../Makefile)** - Automation targets
- **[../TODOS.md](../TODOS.md)** - Development roadmap

---

## Security Considerations

⚠️ **WARNING**: These scripts are powerful and must be used responsibly:

- Never hardcode credentials
- Always validate scope before execution
- Log all operations for audit
- Test in isolated environments first
- Respect detection thresholds
- Follow responsible disclosure

---

## Support

For issues or questions:
- Review role documentation in `../roles/`
- Check `../TODOS.md` for planned features
- Consult `../legal/RESPONSIBLE_USE.md` for guidelines
