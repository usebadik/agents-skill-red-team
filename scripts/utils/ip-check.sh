#!/usr/bin/env bash
# Script: IP Check
# Role: Application Utility
# Description: Validate IPs against scope and blacklists
# Usage: ./ip-check.sh <ip/domain>

set -euo pipefail

# Configuration
SCOPE_FILE="${SCOPE_FILE:-~/redteam/scope.txt}"

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

log_allowed() { echo -e "${GREEN}[ALLOWED]${NC} $1 is in scope"; }
log_blocked() { echo -e "${RED}[BLOCKED]${NC} $1 is NOT in scope"; }

check_cidr() {
    local ip="$1"
    local cidr="$2"
    
    # Use python for CIDR matching (more reliable)
    python3 -c "import ipaddress; exit(0 if ipaddress.ip_address('$ip') in ipaddress.ip_network('$cidr', strict=False) else 1)" 2>/dev/null
}

main() {
    if [ $# -lt 1 ]; then
        echo "Usage: $0 <ip/domain>"
        exit 1
    fi
    
    local target="$1"
    local in_scope=0
    
    if [ ! -f "$SCOPE_FILE" ]; then
        echo "Scope file not found at $SCOPE_FILE"
        exit 1
    fi
    
    while read -r line || [ -n "$line" ]; do
        # Skip comments and empty lines
        [[ "$line" =~ ^#.*$ ]] && continue
        [[ -z "$line" ]] && continue
        
        # Check direct match
        if [[ "$line" == "$target" ]]; then
            in_scope=1
            break
        fi
        
        # Check CIDR
        if [[ "$line" =~ .*/.* ]]; then
            if check_cidr "$target" "$line"; then
                in_scope=1
                break
            fi
        fi
        
        # Check wildcard domain
        if [[ "$line" == "*."* ]]; then
            local suffix="${line#*.}"
            if [[ "$target" == *".$suffix" ]]; then
                in_scope=1
                break
            fi
        fi
        
    done < "$SCOPE_FILE"
    
    if [ $in_scope -eq 1 ]; then
        log_allowed "$target"
        exit 0
    else
        log_blocked "$target"
        exit 1
    fi
}

main "$@"
