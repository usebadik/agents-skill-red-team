#!/usr/bin/env bash
# Script: Audit Log Verification
# Role: Safety Guard
# Description: Centralized audit log verification
# Usage: ./audit-log.sh [search_term]

set -euo pipefail

# Configuration
AUDIT_FILE="${AUDIT_FILE:-~/redteam/audit.log}"

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }

main() {
    local search="${1:-}"
    
    if [ ! -f "$AUDIT_FILE" ]; then
        log_info "Audit file verification: File not found at $AUDIT_FILE"
        exit 0
    fi
    
    log_info "Verifying Audit Log ($AUDIT_FILE)..."
    
    if [ -n "$search" ]; then
        log_info "Searching for: $search"
        grep -i --color=always "$search" "$AUDIT_FILE" || echo "No matches found."
    else
        log_info "Showing last 20 entries:"
        tail -n 20 "$AUDIT_FILE"
    fi
    
    echo ""
    log_info "Total entries: $(wc -l < "$AUDIT_FILE")"
}

main "$@"
