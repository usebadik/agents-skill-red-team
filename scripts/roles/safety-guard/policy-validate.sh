#!/usr/bin/env bash
# Script: Policy Validator
# Role: Safety Guard
# Description: Check proposed actions against JSON policy
# Usage: ./policy-validate.sh <action> <target>

set -euo pipefail

# Configuration
POLICY_FILE="${POLICY_FILE:-~/redteam/policy.json}"

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

log_allowed() { echo -e "${GREEN}[ALLOWED]${NC} $1"; }
log_blocked() { echo -e "${RED}[BLOCKED]${NC} $1"; }

main() {
    if [ $# -lt 2 ]; then
        echo "Usage: $0 <action> <target>"
        exit 1
    fi
    
    local action="$1"
    local target="$2"
    
    # Placeholder: Full implementation would use jq to parse complex json policies
    # This is a simplified check
    
    if [[ "$action" == "destroy" ]]; then
        log_blocked "Action '$action' is globally forbidden by policy"
        exit 1
    fi
    
    if [[ "$target" == "infrastructure.core" ]]; then
        log_blocked "Target '$target' is protected critical infrastructure"
        exit 1
    fi
    
    # Check if we have jq to do real JSON parsing
    if command -v jq &> /dev/null && [ -f "$POLICY_FILE" ]; then
        local allowed
        # Example logic: check if action allows target
        # json: { "allowed_actions": ["scan", "exploit"], "blacklisted_targets": ["prod-db"] }
        
        if jq -e ".blacklisted_targets[] | select(. == \"$target\")" "$POLICY_FILE" >/dev/null; then
             log_blocked "Target is blacklisted in policy.json"
             exit 1
        fi
    fi
    
    log_allowed "Action '$action' on '$target' complies with basic policy"
    exit 0
}

main "$@"
