#!/usr/bin/env bash
# Script: Setup Kali Linux Environment
# Role: Setup
# Description: Configure Kali Linux for Red Team operations

set -euo pipefail

# Source utilities
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }

# Create workspace directories
setup_workspace() {
    log_info "Creating workspace directories..."
    
    mkdir -p ~/redteam/{recon,initial-access,post-exploitation,lateral-movement,persistence,exfiltration,loot,reports}
    
    log_info "Workspace created at ~/redteam/"
}

# Configure Metasploit database
setup_metasploit() {
    log_info "Setting up Metasploit database..."
    
    # Start PostgreSQL
    systemctl start postgresql
    systemctl enable postgresql
    
    # Initialize MSF database
    msfdb init || log_warn "MSF database already initialized"
    
    log_info "Metasploit database configured"
}

# Configure proxychains
setup_proxychains() {
    log_info "Configuring proxychains..."
    
    if [ -f /etc/proxychains4.conf ]; then
        # Backup original
        cp /etc/proxychains4.conf /etc/proxychains4.conf.bak
        
        # Enable dynamic chain
        sed -i 's/^strict_chain/#strict_chain/' /etc/proxychains4.conf
        sed -i 's/#dynamic_chain/dynamic_chain/' /etc/proxychains4.conf
        
        log_info "Proxychains configured for dynamic chain"
    fi
}

# Set up tmux configuration for multi-role operations
setup_tmux() {
    log_info "Configuring tmux for Red Team operations..."
    
    cat > ~/.tmux.conf << 'EOF'
# Red Team tmux configuration
set -g mouse on
set -g history-limit 10000

# Status bar
set -g status-bg colour235
set -g status-fg colour136
set -g status-left '[#S] '
set -g status-right '%Y-%m-%d %H:%M'

# Pane borders
set -g pane-border-style fg=colour240
set -g pane-active-border-style fg=colour136

# Easy config reload
bind-key r source-file ~/.tmux.conf \; display-message "Config reloaded"
EOF
    
    log_info "Tmux configured"
}

# Create operation template
create_operation_template() {
    log_info "Creating operation template..."
    
    cat > ~/redteam/operation-template.md << 'EOF'
# Red Team Operation: [NAME]

**Date**: YYYY-MM-DD  
**Operator**: [Your Name]  
**Objective**: [Operation Goal]

## Scope

**In-Scope**:
- [ ] Domain/IP ranges
- [ ] Time windows

**Out-of-Scope**:
- [ ] Excluded systems

## Authorization

- [ ] Signed SOW/Contract
- [ ] Rules of Engagement documented
- [ ] Emergency contacts identified

## Phases

### Reconnaissance
- [ ] Passive OSINT
- [ ] Active scanning
- [ ] Service enumeration

### Initial Access
- [ ] Vulnerability exploitation
- [ ] Credential attacks

### Post-Exploitation
- [ ] Privilege escalation
- [ ] Credential harvesting

### Persistence
- [ ] Backdoor installation
- [ ] Account creation

### Exfiltration
- [ ] Data collection
- [ ] Secure transfer

## Notes

[Operation notes go here]

## Findings

[Document findings]
EOF
    
    log_info "Operation template created at ~/redteam/operation-template.md"
}

# Set bash aliases for common tools
setup_aliases() {
    log_info "Setting up aliases..."
    
    cat >> ~/.bash_aliases << 'EOF'

# Red Team Aliases
alias ll='ls -lah'
alias scan-quick='nmap -sV -T4 -F'
alias scan-full='nmap -sV -sC -p- -T4'
alias msfconsole='msfconsole -q'
alias serve='python3 -m http.server 8000'
alias listen='nc -lvnp'

# Project shortcuts
alias redteam='cd ~/redteam'
alias agent-skills='cd /opt/agent-skills-red-team'
EOF
    
    log_info "Aliases configured in ~/.bash_aliases"
}

# Create scope validation helper
create_scope_helper() {
    log_info "Creating scope validation helper..."
    
    cat > ~/redteam/scope.txt << 'EOF'
# Scope File Format
# One entry per line
# IP ranges in CIDR notation
# Domains without http://

# Example:
# 192.168.1.0/24
# example.com
# *.example.com

# Add your targets below:

EOF
    
    log_info "Scope file template created at ~/redteam/scope.txt"
}

# Main setup
main() {
    log_info "Configuring Kali Linux for Red Team operations..."
    
    setup_workspace
    setup_metasploit
    setup_proxychains
    setup_tmux
    create_operation_template
    setup_aliases
    create_scope_helper
    
    log_info "Kali Linux setup complete!"
    log_info "Please run 'source ~/.bash_aliases' to load aliases"
}

main "$@"
