#!/usr/bin/env bash
# Script: Status Check
# Role: Orchestrator
# Description: Monitor overall operation status
# Usage: ./status-check.sh

set -euo pipefail

# Configuration
REDTEAM_ROOT="${REDTEAM_ROOT:-~/redteam}"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_header() { echo -e "${YELLOW}=== $1 ===${NC}"; }

main() {
    echo "Red Team Operation Status Check - $(date)"
    echo "========================================="
    echo ""
    
    log_header "Reconnaissance"
    if [ -d "${REDTEAM_ROOT}/recon" ]; then
        echo "Files: $(find "${REDTEAM_ROOT}/recon" -type f | wc -l)"
        echo "Last Activity: $(ls -t "${REDTEAM_ROOT}/recon" 2>/dev/null | head -n 1)"
    else
        echo "No data."
    fi
    echo ""
    
    log_header "Loot Collected"
    if [ -d "${REDTEAM_ROOT}/loot" ]; then
        find "${REDTEAM_ROOT}/loot" -maxdepth 2 -type f -exec ls -lh {} \; | awk '{print $5, $9}'
    else
        echo "No loot."
    fi
    echo ""
    
    log_header "Active Persistence"
    if [ -f "${REDTEAM_ROOT}/persistence/cleanup.txt" ]; then
        cat "${REDTEAM_ROOT}/persistence/cleanup.txt"
    else
        echo "No persistence tracked."
    fi
    
    echo ""
    echo "Status Check Complete."
}

main "$@"
