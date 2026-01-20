#!/usr/bin/env bash
# Script: Approve Action
# Role: Orchestrator
# Description: Log approval for high-risk actions
# Usage: ./approve-action.sh <role> <action> <approver>

set -euo pipefail

# Configuration
APPROVAL_LOG="${APPROVAL_LOG:-~/redteam/approvals.log}"

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[APPROVED]${NC} $1"; }

main() {
    if [ $# -lt 3 ]; then
        echo "Usage: $0 <role> <action> <approver>"
        exit 1
    fi
    
    local role="$1"
    local action="$2"
    local approver="$3"
    local timestamp=$(date -Iseconds)
    
    # In a real system, this might cryptographically sign the approval
    
    log_info "Action '$action' by '$role' APPROVED by '$approver'"
    
    echo "$timestamp | $role | $action | APPROVED BY $approver" >> "$APPROVAL_LOG"
}

main "$@"
