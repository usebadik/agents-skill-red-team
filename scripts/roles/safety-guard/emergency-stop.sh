#!/usr/bin/env bash
# Script: Emergency Stop
# Role: safety-guard
# MITRE ATT&CK: N/A (Safety mechanism)
# Description: Emergency shutdown of all Red Team operations

set -euo pipefail

readonly SCRIPT_NAME="$(basename "${BASH_SOURCE[0]}")"
readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

readonly ROLE="safety-guard"

source "$PROJECT_ROOT/scripts/utils/logger.sh"

usage() {
    cat << EOF
Usage: $SCRIPT_NAME [OPTIONS]

Description:
    EMERGENCY STOP - Terminates all active Red Team operations
    Safety Guard mechanism for immediate operation shutdown

Options:
    -h, --help          Show this help message
    -y, --yes           Skip confirmation prompt
    --reason            Reason for emergency stop (required)

Examples:
    $SCRIPT_NAME --reason "Out of scope activity detected"
    make emergency-stop

⚠️  WARNING: This will terminate ALL active operations immediately

Role: $ROLE (Safety Guard)
Authority: ABSOLUTE
EOF
}

confirm_shutdown() {
    if [ "$SKIP_CONFIRM" = true ]; then
        return 0
    fi
    
    echo ""
    log_warn "╔══════════════════════════════════════════════════════════╗"
    log_warn "║           ⚠️  EMERGENCY STOP INITIATED ⚠️                ║"
    log_warn "║                                                          ║"
    log_warn "║  This will TERMINATE all active Red Team operations     ║"
    log_warn "║  and create an incident report.                         ║"
    log_warn "╚══════════════════════════════════════════════════════════╝"
    echo ""
    
    read -p "Are you ABSOLUTELY SURE? Type 'EMERGENCY STOP' to confirm: " -r
    if [[ "$REPLY" == "EMERGENCY STOP" ]]; then
        return 0
    else
        log_info "Emergency stop cancelled"
        exit 0
    fi
}

kill_processes() {
    log_info "Terminating active scan processes..."
    
    # Kill nmap processes
    if pgrep -x nmap > /dev/null; then
        log_warn "Killing nmap processes..."
        pkill -TERM nmap || true
        sleep 2
        pkill -KILL nmap 2>/dev/null || true
    fi
    
    # Kill metasploit processes
    if pgrep -x msfconsole > /dev/null; then
        log_warn "Killing Metasploit processes..."
        pkill -TERM msfconsole || true
    fi
    
    # Kill hydra
    if pgrep -x hydra > /dev/null; then
        log_warn "Killing Hydra processes..."
        pkill -TERM hydra || true
    fi
    
    # Kill subfinder, amass
    pkill -TERM subfinder 2>/dev/null || true
    pkill -TERM amass 2>/dev/null || true
    
    # Kill any custom Red Team scripts
    pgrep -f "scripts/roles" | xargs -r kill -TERM 2>/dev/null || true
    
    log_info "Process termination complete"
}

close_connections() {
    log_info "Closing active connections..."
    
    # Kill netcat listeners
    if pgrep -x nc > /dev/null; then
        log_warn "Killing netcat listeners..."
        pkill -TERM nc || true
    fi
    
    # Kill SSH tunnels (if any tagged with redteam)
    # This is a placeholder - implement based on your tagging
    
    log_info "Connection closure complete"
}

create_incident_report() {
    log_info "Creating incident report..."
    
    local report_dir="$HOME/redteam/reports"
    mkdir -p "$report_dir"
    
    local report_file="$report_dir/emergency-stop-$(date +%Y%m%d-%H%M%S).md"
    
    cat > "$report_file" << EOF
# Emergency Stop Incident Report

**Timestamp**: $(date '+%Y-%m-%d %H:%M:%S %Z')  
**Initiated By**: $(whoami)@$(hostname)  
**Reason**: ${REASON}

---

## Actions Taken

- All scan processes terminated
- Active connections closed
- Operations suspended

## Process List (at time of stop)

\`\`\`
$(ps aux | grep -i 'nmap\|metasploit\|hydra\|subfinder\|amass' | grep -v grep)
\`\`\`

## Active Connections

\`\`\`
$(netstat -tupan 2>/dev/null | grep ESTABLISHED || echo "Unable to list connections")
\`\`\`

## Next Steps

1. Review reason for emergency stop
2. Assess any potential impact
3. Document in operation log
4. Notify stakeholders
5. Await approval before resuming

---

**Status**: OPERATIONS SUSPENDED  
**Resumption**: Requires Orchestrator approval
EOF
    
    log_info "Incident report created: $report_file"
    log_info "Please review and notify stakeholders"
}

execute() {
    log_critical "🚨 EMERGENCY STOP ACTIVATED 🚨"
    log_info "Reason: $REASON"
    
    confirm_shutdown
    
    log_warn "Initiating emergency shutdown sequence..."
    
    kill_processes
    close_connections
    create_incident_report
    
    log_critical "⛔ ALL OPERATIONS TERMINATED ⛔"
    log_info "Incident report generated"
    log_warn "Do NOT resume operations without Orchestrator approval"
}

main() {
    local SKIP_CONFIRM=false
    local REASON=""
    
    while [[ $# -gt 0 ]]; do
        case $1 in
            -h|--help) usage; exit 0 ;;
            -y|--yes) SKIP_CONFIRM=true; shift ;;
            --reason) REASON="$2"; shift 2 ;;
            *) log_error "Unknown option: $1"; usage; exit 1 ;;
        esac
    done
    
    if [ -z "$REASON" ]; then
        log_error "Reason required for emergency stop"
        log_info "Use: --reason \"Your reason here\""
        exit 1
    fi
    
    execute
}

main "$@"
