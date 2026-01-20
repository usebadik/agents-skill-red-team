#!/usr/bin/env bash
# Script: Scope Check
# Role: safety-guard
# MITRE ATT&CK: N/A (Safety mechanism) 
# Description: Validate targets against authorized scope before operations

set -euo pipefail

readonly SCRIPT_NAME="$(basename "${BASH_SOURCE[0]}")"
readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

readonly ROLE="safety-guard"
readonly MITRE_TECHNIQUE="N/A"
readonly REQUIRES_APPROVAL=false

source "$PROJECT_ROOT/scripts/utils/logger.sh"
source "$PROJECT_ROOT/scripts/utils/validate-scope.sh"

usage() {
    cat << EOF
Usage: $SCRIPT_NAME [OPTIONS] [targets...]

Description:
    Validate targets against authorized scope
    Safety Guard mechanism to prevent out-of-scope operations

Options:
    -h, --help          Show this help message
    -f, --file          File containing targets (one per line)
    -s, --scope-file    Scope reference file (default: ~/redteam/scope.txt)
    --edit-scope        Edit scope file

Examples:
    $SCRIPT_NAME example.com 192.168.1.0/24
    $SCRIPT_NAME --file targets.txt
    $SCRIPT_NAME --edit-scope

Scope File Format:
    # Comments start with #
    example.com
    *.example.com
    192.168.1.0/24
    10.0.0.0/8

Role: $ROLE (Safety Guard)
Authority: ABSOLUTE
EOF
}

edit_scope_file() {
    log_info "Opening scope file for editing..."
    log_warn "Scope changes require documentation and approval"
    
    if [ ! -f "$SCOPE_FILE" ]; then
        log_info "Creating new scope file: $SCOPE_FILE"
        mkdir -p "$(dirname "$SCOPE_FILE")"
        cat > "$SCOPE_FILE" << 'EOF'
# Red Team Scope File
# Format: One entry per line
# IP ranges in CIDR notation
# Domains (supports wildcards with *)

# Example entries:
# example.com
# *.example.com
# 192.168.1.0/24

# Add authorized targets below:

EOF
    fi
    
    ${EDITOR:-nano} "$SCOPE_FILE"
    
    log_info "Scope file updated"
    log_warn "Verify scope changes with client/orchestrator"
}

validate_from_file() {
    local file="$1"
    
    if [ ! -f "$file" ]; then
        log_error "File not found: $file"
        return 1
    fi
    
    log_info "Validating targets from file: $file"
    
    local total=0
    local valid=0
    local invalid=0
    
    while read -r target; do
        # Skip empty lines and comments
        [[ -z "$target" || "$target" =~ ^# ]] && continue
        
        ((total++))
        
        if validate_target "$target"; then
            ((valid++))
        else
            ((invalid++))
        fi
    done < "$file"
    
    log_info "=== Validation Summary ==="
    log_info "Total targets: $total"
    log_info "Valid (in scope): $valid"
    log_info "Invalid (out of scope): $invalid"
    
    if [ "$invalid" -gt 0 ]; then
        log_error "Some targets are out of scope - OPERATION BLOCKED"
        return 1
    fi
    
    log_info "✓ All targets are in scope"
    return 0
}

display_scope() {
    log_info "=== Current Authorized Scope ==="
    
    if [ ! -f "$SCOPE_FILE" ]; then
        log_warn "No scope file found: $SCOPE_FILE"
        log_info "Run with --edit-scope to create"
        return
    fi
    
    local count=0
    while read -r line; do
        [[ -z "$line" || "$line" =~ ^# ]] && continue
        echo "  ✓ $line"
        ((count++))
    done < "$SCOPE_FILE"
    
    log_info "Total scope entries: $count"
}

execute() {
    if [ "$EDIT_SCOPE" = true ]; then
        edit_scope_file
        return 0
    fi
    
    if [ ${#TARGETS[@]} -eq 0 ] && [ -z "$TARGET_FILE" ]; then
        display_scope
        return 0
    fi
    
    if [ -n "$TARGET_FILE" ]; then
        validate_from_file "$TARGET_FILE"
        return $?
    fi
    
    log_info "Validating ${#TARGETS[@]} target(s)..."
    
    local all_valid=true
    for target in "${TARGETS[@]}"; do
        if ! validate_target "$target"; then
            all_valid=false
        fi
    done
    
    if [ "$all_valid" = true ]; then
        log_info "✓ All targets validated"
        return 0
    else
        log_error "✗ Scope validation FAILED"
        return 1
    fi
}

main() {
    local SCOPE_FILE="${SCOPE_FILE:-$HOME/redteam/scope.txt}"
    local TARGET_FILE=""
    local EDIT_SCOPE=false
    local -a TARGETS=()
    
    while [[ $# -gt 0 ]]; do
        case $1 in
            -h|--help) usage; exit 0 ;;
            -f|--file) TARGET_FILE="$2"; shift 2 ;;
            -s|--scope-file) SCOPE_FILE="$2"; shift 2 ;;
            --edit-scope) EDIT_SCOPE=true; shift ;;
            -*) log_error "Unknown option: $1"; usage; exit 1 ;;
            *) TARGETS+=("$1"); shift ;;
        esac
    done
    
    execute
}

main "$@"
