#!/usr/bin/env bash
# Script: Validate Route
# Role: Lateral Movement
# Description: Check connectivity to target via pivot
# Usage: ./validate-route.sh <target_ip> [port]

set -euo pipefail

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

log_success() { echo -e "${GREEN}[CONNECTED]${NC} Route to $1 is open"; }
log_fail() { echo -e "${RED}[UNREACHABLE]${NC} Cannot reach $1"; }

main() {
    if [ $# -lt 1 ]; then
        echo "Usage: $0 <target_ip> [port]"
        exit 1
    fi
    
    local target="$1"
    local port="${2:-445}" # Default to SMB
    
    if nc -z -w 3 "$target" "$port" &>/dev/null; then
        log_success "$target:$port"
    else
        log_fail "$target:$port"
    fi
}

main "$@"
