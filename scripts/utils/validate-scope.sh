#!/usr/bin/env bash
# Utility: Scope Validator
# Role: Safety Guard
# Description: Validate targets are within authorized scope

set -euo pipefail

# Source logger
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/logger.sh"

# Scope file location
SCOPE_FILE="${SCOPE_FILE:-$HOME/redteam/scope.txt}"

# Load scope from file
load_scope() {
    if [ ! -f "$SCOPE_FILE" ]; then
        log_error "Scope file not found: $SCOPE_FILE"
        log_info "Create scope file with one target per line"
        return 1
    fi
    
    # Read scope, ignoring comments and empty lines
    grep -v '^#' "$SCOPE_FILE" | grep -v '^$' || true
}

# Check if IP is in CIDR range
ip_in_cidr() {
    local ip="$1"
    local cidr="$2"
    
    python3 -c "
import ipaddress
import sys
try:
    ip_obj = ipaddress.ip_address('$ip')
    network = ipaddress.ip_network('$cidr', strict=False)
    sys.exit(0 if ip_obj in network else 1)
except:
    sys.exit(1)
"
}

# Check if domain matches scope
domain_matches() {
    local target="$1"
    local scope_entry="$2"
    
    # Exact match
    if [ "$target" = "$scope_entry" ]; then
        return 0
    fi
    
    # Wildcard match (*.example.com)
    if [[ "$scope_entry" == \** ]]; then
        local domain="${scope_entry#\*.}"
        if [[ "$target" == *"$domain" ]]; then
            return 0
        fi
    fi
    
    return 1
}

# Validate single target
validate_target() {
    local target="$1"
    
    log_debug "Validating target: $target"
    
    # Load scope
    local scope
    scope=$(load_scope) || return 1
    
    # Check each scope entry
    while read -r entry; do
        [ -z "$entry" ] && continue
        
        # IP/CIDR check
        if [[ "$entry" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+ ]]; then
            if ip_in_cidr "$target" "$entry" 2>/dev/null; then
                log_info "✓ Target $target is in scope (matches $entry)"
                return 0
            fi
        fi
        
        # Domain check
        if domain_matches "$target" "$entry"; then
            log_info "✓ Target $target is in scope (matches $entry)"
            return 0
        fi
    done <<< "$scope"
    
    log_error "✗ Target $target is OUT OF SCOPE"
    return 1
}

# Validate multiple targets
validate_targets() {
    local all_valid=true
    
    for target in "$@"; do
        if ! validate_target "$target"; then
            all_valid=false
        fi
    done
    
    if [ "$all_valid" = true ]; then
        return 0
    else
        return 1
    fi
}

# Main
if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
    # Script is being executed directly
    if [ $# -eq 0 ]; then
        echo "Usage: $0 <target1> [target2] [...]"
        echo "  Validates targets against scope file: $SCOPE_FILE"
        exit 1
    fi
    
    validate_targets "$@"
fi
