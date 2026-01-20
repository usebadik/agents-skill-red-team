#!/usr/bin/env bash
# Script: Subdomain Enumerator
# Role: recon
# MITRE ATT&CK: T1590.001 - Domain Properties
# Description: Multi-tool subdomain enumeration using subfinder, amass, and brute-forcing

set -euo pipefail

readonly SCRIPT_NAME="$(basename "${BASH_SOURCE[0]}")"
readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

readonly ROLE="recon"
readonly MITRE_TECHNIQUE="T1590.001"
readonly REQUIRES_APPROVAL=false

source "$PROJECT_ROOT/scripts/utils/logger.sh"
source "$PROJECT_ROOT/scripts/utils/validate-scope.sh"

usage() {
    cat << EOF
Usage: $SCRIPT_NAME [OPTIONS] <domain>

Description:
    Multi-tool subdomain enumeration

Options:
    -h, --help          Show this help message
    -d, --dry-run       Show commands without executing
    -t, --target        Target domain (required)
    -o, --output        Output directory (default: ~/redteam/recon)
    -m, --method        Method: passive|active|all (default: passive)
    --wordlist          Custom wordlist for brute-forcing

Methods:
    passive - Use subfinder and amass (recommended for stealth)
    active  - DNS brute-forcing
    all     - Combine passive and active

Tools used:
    - subfinder (from ProjectDiscovery)
    - amass (from OWASP)
    - dnsrecon (built-in Kali)

Examples:
    $SCRIPT_NAME --target example.com
    $SCRIPT_NAME --target example.com --method all

MITRE ATT&CK: $MITRE_TECHNIQUE
Role: $ROLE
Detection: LOW (passive), MEDIUM (active)
EOF
}

check_dependencies() {
    log_info "Checking dependencies..."
    
    local deps=("host")
    
    if [[ "$METHOD" == "passive" || "$METHOD" == "all" ]]; then
        deps+=("subfinder" "amass")
    fi
    
    if [[ "$METHOD" == "active" || "$METHOD" == "all" ]]; then
        deps+=("dnsrecon")
    fi
    
    for dep in "${deps[@]}"; do
        if ! command -v "$dep" &> /dev/null; then
            log_error "Required tool not found: $dep"
            return 1
        fi
    done
    
    log_info "Dependencies satisfied"
    return 0
}

validate_inputs() {
    log_info "Validating inputs..."
    
    if [ -z "${TARGET:-}" ]; then
        log_error "Target domain not specified"
        usage
        return 1
    fi
    
    # Validate scope
    if ! validate_target "$TARGET"; then
        log_error "Target is out of scope"
        return 1
    fi
    
    log_info "Input validation passed"
    return 0
}

run_subfinder() {
    log_info "Running subfinder..."
    
    local outfile="$OUTPUT_DIR/subfinder-${TARGET}.txt"
    
    if [ "$DRY_RUN" = true ]; then
        log_info "[DRY RUN] subfinder -d $TARGET -o $outfile"
    else
        subfinder -d "$TARGET" -o "$outfile" -silent
        log_info "Subfinder found $(wc -l < "$outfile") subdomains"
    fi
}

run_amass() {
    log_info "Running amass..."
    
    local outfile="$OUTPUT_DIR/amass-${TARGET}.txt"
    
    if [ "$DRY_RUN" = true ]; then
        log_info "[DRY RUN] amass enum -passive -d $TARGET -o $outfile"
    else
        amass enum -passive -d "$TARGET" -o "$outfile"
        log_info "Amass found $(wc -l < "$outfile") subdomains"
    fi
}

run_dnsrecon() {
    log_info "Running dnsrecon (brute-force)..."
    
    local outfile="$OUTPUT_DIR/dnsrecon-${TARGET}.json"
    local wordlist_arg=""
    
    if [ -n "${WORDLIST:-}" ]; then
        wordlist_arg="-D $WORDLIST"
    fi
    
    if [ "$DRY_RUN" = true ]; then
        log_info "[DRY RUN] dnsrecon -d $TARGET -t brt $wordlist_arg -j $outfile"
    else
        dnsrecon -d "$TARGET" -t brt $wordlist_arg -j "$outfile" || true
        log_info "DNSrecon results saved to $outfile"
    fi
}

merge_results() {
    log_info "Merging and deduplicating results..."
    
    local merged="$OUTPUT_DIR/subdomains-${TARGET}-$(date +%Y%m%d-%H%M%S).txt"
    
    # Combine all results
    cat "$OUTPUT_DIR"/*-"${TARGET}".txt 2>/dev/null | sort -u > "$merged" || touch "$merged"
    
    local total=$(wc -l < "$merged")
    log_info "Total unique subdomains: $total"
    log_info "Results saved to: $merged"
    
    # Show sample
    if [ "$total" -gt 0 ]; then
        log_info "=== Sample Results (first 10) ==="
        head -10 "$merged"
    fi
}

execute() {
    log_info "Starting subdomain enumeration..."
    log_info "Target: $TARGET"
    log_info "Method: $METHOD"
    log_info "MITRE: $MITRE_TECHNIQUE"
    
    mkdir -p "$OUTPUT_DIR"
    
    if [[ "$METHOD" == "passive" || "$METHOD" == "all" ]]; then
        run_subfinder
        run_amass
    fi
    
    if [[ "$METHOD" == "active" || "$METHOD" == "all" ]]; then
        run_dnsrecon
    fi
    
    if [ "$DRY_RUN" = false ]; then
        merge_results
    fi
    
    log_info "Subdomain enumeration complete"
}

cleanup() {
    log_debug "Cleanup complete"
}

error_handler() {
    log_error "Script failed at line $1"
    cleanup
    exit 1
}

main() {
    trap 'error_handler ${LINENO}' ERR
    trap cleanup EXIT
    
    local DRY_RUN=false
    local TARGET=""
    local METHOD="passive"
    local OUTPUT_DIR="$HOME/redteam/recon"
    local WORDLIST=""
    
    while [[ $# -gt 0 ]]; do
        case $1 in
            -h|--help) usage; exit 0 ;;
            -d|--dry-run) DRY_RUN=true; shift ;;
            -t|--target) TARGET="$2"; shift 2 ;;
            -m|--method) METHOD="$2"; shift 2 ;;
            -o|--output) OUTPUT_DIR="$2"; shift 2 ;;
            --wordlist) WORDLIST="$2"; shift 2 ;;
            *) log_error "Unknown option: $1"; usage; exit 1 ;;
        esac
    done
    
    check_dependencies || exit 1
    validate_inputs || exit 1
    execute
}

main "$@"
