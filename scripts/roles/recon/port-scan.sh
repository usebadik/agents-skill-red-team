#!/usr/bin/env bash
# Script: Port Scanner
# Role: recon
# MITRE ATT&CK: T1046 - Network Service Discovery  
# Description: Intelligent nmap wrapper with multiple scanning profiles

set -euo pipefail

#==============================================
# Configuration
#==============================================

readonly SCRIPT_NAME="$(basename "${BASH_SOURCE[0]}")"
readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

# Role information
readonly ROLE="recon"
readonly MITRE_TECHNIQUE="T1046"
readonly REQUIRES_APPROVAL=false

# Source utilities
source "$PROJECT_ROOT/scripts/utils/logger.sh"
source "$PROJECT_ROOT/scripts/utils/validate-scope.sh"

# Scan profiles
declare -A PROFILES=(
    [quick]="-sV -T4 -F"
    [standard]="-sV -sC -T3"
    [full]="-sV -sC -p- -T4"
    [stealth]="-sS -T2 -f"
    [udp]="-sU --top-ports 100"
)

#==============================================
# Functions
#==============================================

usage() {
    cat << EOF
Usage: $SCRIPT_NAME [OPTIONS] <target>

Description:
    Intelligent nmap wrapper with multiple scanning profiles

Options:
    -h, --help          Show this help message
    -d, --dry-run       Show command without executing
    -t, --target        Target to scan (required)
    -p, --profile       Scan profile: quick|standard|full|stealth|udp (default: standard)
    -o, --output        Output directory (default: ~/redteam/recon)
    --ports             Custom ports (overrides profile)

Profiles:
    quick    - Fast scan of common ports (-sV -T4 -F)
    standard - Standard scan with scripts (-sV -sC -T3)
    full     - Full port scan (-sV -sC -p- -T4)
    stealth  - Stealthy SYN scan (-sS -T2 -f)
    udp      - Top 100 UDP ports (-sU --top-ports 100)

Examples:
    $SCRIPT_NAME --target example.com
    $SCRIPT_NAME --target 192.168.1.0/24 --profile stealth
    $SCRIPT_NAME --target example.com --ports 80,443,8080

MITRE ATT&CK: $MITRE_TECHNIQUE
Role: $ROLE
Detection: MEDIUM (visible in network logs/IDS)
EOF
}

check_dependencies() {
    log_info "Checking dependencies..."
    
    if ! command -v nmap &> /dev/null; then
        log_error "nmap not found"
        log_info "Install with: apt-get install nmap"
        return 1
    fi
    
   log_info "Dependencies satisfied"
    return 0
}

validate_inputs() {
    log_info "Validating inputs..."
    
    if [ -z "${TARGET:-}" ]; then
        log_error "Target not specified"
        usage
        return 1
    fi
    
    # Validate scope
    if ! validate_target "$TARGET"; then
        log_error "Target is out of scope"
        return 1
    fi
    
    # Validate profile
    if [ -n "${CUSTOM_PORTS:-}" ]; then
        log_debug "Using custom ports: $CUSTOM_PORTS"
    elif [ ! -v PROFILES["$PROFILE"] ]; then
        log_error "Invalid profile: $PROFILE"
        log_info "Valid profiles: ${!PROFILES[*]}"
        return 1
    fi
    
    log_info "Input validation passed"
    return 0
}

execute() {
    log_info "Starting port scan..."
    log_info "Role: $ROLE"
    log_info "Target: $TARGET"
    log_info "Profile: $PROFILE"
    log_info "MITRE: $MITRE_TECHNIQUE"
    
    # Create output directory
    mkdir -p "$OUTPUT_DIR"
    
    # Build nmap command
    local nmap_cmd="nmap"
    
    if [ -n "${CUSTOM_PORTS:-}" ]; then
        nmap_cmd+=" -p $CUSTOM_PORTS"
    else
        nmap_cmd+=" ${PROFILES[$PROFILE]}"
    fi
    
    # Output formats
    local basename="$OUTPUT_DIR/$(echo "$TARGET" | tr '/' '_')-$(date +%Y%m%d-%H%M%S)"
    nmap_cmd+=" -oN ${basename}.nmap"
    nmap_cmd+=" -oX ${basename}.xml"
    nmap_cmd+=" $TARGET"
    
    if [ "$DRY_RUN" = true ]; then
        log_info "[DRY RUN] Would execute: $nmap_cmd"
    else
        log_info "Executing: $nmap_cmd"
        eval "$nmap_cmd"
        
        log_info "Scan complete!"
        log_info "Results saved to:"
        log_info "  - ${basename}.nmap (text)"
        log_info "  - ${basename}.xml (XML)"
        
        # Quick summary
        if [ -f "${basename}.nmap" ]; then
            log_info "=== Quick Summary ==="
            grep "open" "${basename}.nmap" | head -20
        fi
    fi
}

cleanup() {
    log_debug "Cleanup complete"
}

error_handler() {
    local line_no=$1
    log_error "Script failed at line $line_no"
    cleanup
    exit 1
}

#==============================================
# Main
#==============================================

main() {
    trap 'error_handler ${LINENO}' ERR
    trap cleanup EXIT
    
    # Parse arguments
    local DRY_RUN=false
    local TARGET=""
    local PROFILE="standard"
    local OUTPUT_DIR="$HOME/redteam/recon"
    local CUSTOM_PORTS=""
    
    while [[ $# -gt 0 ]]; do
        case $1 in
            -h|--help)
                usage
                exit 0
                ;;
            -d|--dry-run)
                DRY_RUN=true
                shift
                ;;
            -t|--target)
                TARGET="$2"
                shift 2
                ;;
            -p|--profile)
                PROFILE="$2"
                shift 2
                ;;
            -o|--output)
                OUTPUT_DIR="$2"
                shift 2
                ;;
            --ports)
                CUSTOM_PORTS="$2"
                shift 2
                ;;
            *)
                log_error "Unknown option: $1"
                usage
                exit 1
                ;;
        esac
    done
    
    check_dependencies || exit 1
    validate_inputs || exit 1
    execute
}

main "$@"
