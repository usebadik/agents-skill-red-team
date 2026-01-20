#!/usr/bin/env bash
# Script: Spread Map
# Role: Lateral Movement
# Description: Track network propagation and accessible hosts
# Usage: ./spread-map.sh [add|view] [host] [access_method]

set -euo pipefail

# Configuration
MAP_FILE="${MAP_FILE:-~/redteam/lateral-movement/network_map.csv}"

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

main() {
    local action="${1:-view}"
    
    if [ ! -f "$MAP_FILE" ]; then
        echo "Timestamp,Host,Method,Status" > "$MAP_FILE"
    fi
    
    if [ "$action" == "add" ]; then
        local host="${2:-unknown}"
        local method="${3:-u/p}"
        echo "$(date),${host},${method},Compromised" >> "$MAP_FILE"
        echo "Added $host to map."
    else
        echo "Network Spread Map:"
        column -s, -t < "$MAP_FILE"
    fi
}

main "$@"
