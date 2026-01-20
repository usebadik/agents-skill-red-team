#!/usr/bin/env bash
# Script: Cleanup List
# Role: Persistence
# Description: Track installed persistence for clean removal
# Usage: ./cleanup-list.sh [add|list] [item]

set -euo pipefail

# Configuration
CLEANUP_FILE="${CLEANUP_FILE:-~/redteam/persistence/cleanup.txt}"

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

main() {
    local action="${1:-list}"
    
    mkdir -p "$(dirname "$CLEANUP_FILE")"
    
    if [ "$action" == "add" ]; then
        local item="${2:-unknown}"
        echo "$(date) - $item" >> "$CLEANUP_FILE"
        echo "Added to cleanup list: $item"
    else
        echo "Persistence Cleanup List:"
        if [ -f "$CLEANUP_FILE" ]; then
            cat "$CLEANUP_FILE"
        else
            echo "No items tracked."
        fi
    fi
}

main "$@"
