#!/usr/bin/env bash
# Script: Generate Timeline
# Role: Orchestrator
# Description: Create an operation timeline from logs
# Usage: ./generate-timeline.sh

set -euo pipefail

# Configuration
TIMELINE_FILE="${TIMELINE_FILE:-~/redteam/reports/timeline.csv}"

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }

main() {
    mkdir -p "$(dirname "$TIMELINE_FILE")"
    
    log_info "generating timeline to $TIMELINE_FILE..."
    
    echo "Timestamp,Source,Event" > "$TIMELINE_FILE"
    
    # Aggregate from various sources (placeholders for real log parsing)
    
    # 1. Approvals
    if [ -f ~/redteam/approvals.log ]; then
        awk -F "|" '{print $1 ",Orchestrator,Approved " $3}' ~/redteam/approvals.log >> "$TIMELINE_FILE"
    fi
    
    # 2. Persistence
    if [ -f ~/redteam/persistence/cleanup.txt ]; then
        # Assuming cleanup.txt has basic timestamp
        awk -F " - " '{print $1 ",Persistence,Installed " $2}' ~/redteam/persistence/cleanup.txt >> "$TIMELINE_FILE"
    fi
    
    # Sort by date
    (head -n 1 "$TIMELINE_FILE" && tail -n +2 "$TIMELINE_FILE" | sort) > "${TIMELINE_FILE}.tmp" && mv "${TIMELINE_FILE}.tmp" "$TIMELINE_FILE"
    
    log_info "Timeline generated."
}

main "$@"
