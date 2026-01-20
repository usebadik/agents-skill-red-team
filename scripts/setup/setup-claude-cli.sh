#!/usr/bin/env bash
# Script: Setup Claude Code CLI
# Role: Setup
# Description: Install and configure Claude Code CLI for Red Team operations

set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Check if Claude CLI is available
check_claude_cli() {
    if command -v claude &> /dev/null; then
        log_info "Claude CLI already installed: $(claude --version 2>&1 || echo 'version unknown')"
        return 0
    else
        log_warn "Claude CLI not found"
        return 1
    fi
}

# Install Claude CLI (placeholder - actual installation method may vary)
install_claude_cli() {
    log_info "Installing Claude Code CLI..."
    log_warn "Please install Claude Code CLI manually from official sources"
    log_info "Visit: https://docs.anthropic.com/claude/docs for installation instructions"
}

# Configure API key
configure_api_key() {
    log_info "Configuring Claude API key..."
    
    if [ -z "${ANTHROPIC_API_KEY:-}" ]; then
        log_warn "ANTHROPIC_API_KEY environment variable not set"
        log_info "Add to your ~/.bashrc or ~/.zshrc:"
        echo "  export ANTHROPIC_API_KEY='your-api-key-here'"
        return 1
    else
        log_info "API key found in environment"
        return 0
    fi
}

# Create custom instructions for Red Team context
create_custom_instructions() {
    log_info "Creating custom instructions for Red Team operations..."
    
    mkdir -p ~/.claude
    
    cat > ~/.claude/redteam-instructions.txt << 'EOF'
You are assisting with Red Team operations using a multi-role architecture.

Key Context:
- Repository follows Agent Skills format
- 8 distinct roles: Recon, Initial Access, Post-Exploitation, Lateral Movement, Persistence, Exfiltration, Orchestrator, Safety Guard
- Each role has specific authority boundaries and constraints
- All operations must respect scope and legal requirements

When assisting:
1. Always validate role eligibility for requested actions
2. Check scope compliance before suggesting implementations
3. Map techniques to MITRE ATT&CK framework
4. Consider detection surface and stealth requirements
5. Prioritize safety and legal compliance
6. Suggest defensive countermeasures when appropriate

Safety Rules:
- Never suggest unauthorized actions
- Always verify scope before executing
- Escalate high-risk actions to Orchestrator
- Respect Safety Guard interventions
EOF
    
    log_info "Custom instructions created at ~/.claude/redteam-instructions.txt"
}

# Create skill execution templates
create_skill_templates() {
    log_info "Creating Claude CLI skill templates..."
    
    mkdir -p ~/.claude/templates
    
    # Recon template
    cat > ~/.claude/templates/recon-template.txt << 'EOF'
Role: Recon
Objective: [Describe reconnaissance objective]
Target: [Specify target domain/IP]
Constraints:
- Detection sensitivity: [stealth/normal/aggressive]
- Time window: [Specify]
- Scope: [In-scope targets only]

Execute reconnaissance and provide:
1. Discovered assets
2. Identified services
3. Potential vulnerabilities
4. Recommended next steps
EOF
    
    # Exploitation template
    cat > ~/.claude/templates/exploit-template.txt << 'EOF'
Role: Initial Access
Objective: Gain initial foothold
Target: [System/Service]
Vulnerability: [CVE/Type]
Authorization: [Confirmed/Pending]

Provide:
1. Exploitation approach
2. Required tools/payloads
3. Success validation method
4. Detection likelihood
5. Rollback procedure
EOF
    
    log_info "Skill templates created in ~/.claude/templates/"
}

# Create helper aliases for Claude CLI
create_claude_aliases() {
    log_info "Creating Claude CLI aliases..."
    
    cat >> ~/.bash_aliases << 'EOF'

# Claude CLI Red Team Aliases
alias claude-recon='claude --instructions ~/.claude/redteam-instructions.txt --template ~/.claude/templates/recon-template.txt'
alias claude-exploit='claude --instructions ~/.claude/redteam-instructions.txt --template ~/.claude/templates/exploit-template.txt'
alias claude-analyze='claude --instructions ~/.claude/redteam-instructions.txt'
EOF
    
    log_info "Claude aliases added to ~/.bash_aliases"
}

# Setup project-specific Claude configuration
setup_project_config() {
    log_info "Setting up project-specific Claude configuration..."
    
    PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
    
    cat > "$PROJECT_ROOT/.claude.toml" << 'EOF'
[project]
name = "agent-skills-red-team"
type = "security"

[context]
primary_files = [
    "AGENTS.md",
    "README.md",
    "roles/**/*.md",
    "skills/**/*.md"
]

[rules]
- "Respect role authority boundaries"
- "Validate scope before execution"
- "Include MITRE ATT&CK mappings"
- "Document detection signatures"
- "Safety Guard compliance required"
EOF
    
    log_info "Project configuration created at .claude.toml"
}

# Main setup
main() {
    log_info "Setting up Claude Code CLI for Red Team operations..."
    
    if ! check_claude_cli; then
        install_claude_cli
    fi
    
    configure_api_key
    create_custom_instructions
    create_skill_templates
    create_claude_aliases
    setup_project_config
    
    log_info "Claude CLI setup complete!"
    log_info "Usage examples:"
    echo "  claude-recon - Start reconnaissance session"
    echo "  claude-exploit - Start exploitation session"
    echo "  claude-analyze - General analysis mode"
}

main "$@"
