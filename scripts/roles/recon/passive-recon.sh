#!/usr/bin/env bash
# Script: Passive Reconnaissance
# Role: recon
# MITRE ATT&CK: T1589 - Gather Victim Identity Information
# Description: OSINT automation using theHarvester and other passive tools

set -euo pipefail

readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
readonly ROLE="recon"
readonly MITRE_TECHNIQUE="T1589"
readonly REQUIRES_APPROVAL=false

source "$PROJECT_ROOT/scripts/utils/logger.sh"
source "$PROJECT_ROOT/scripts/utils/validate-scope.sh"

usage() {
    cat << EOF
Usage: $(basename "$0") [OPTIONS] <domain>

Description:
    Passive OSINT collection using theHarvester

Options:
    -h, --help          Show help
    -t, --target        Target domain (required)
    -o, --output        Output directory (default: ~/redteam/recon)
    -s, --sources       Data sources (default: google,bing,linkedin)

MITRE ATT&CK: $MITRE_TECHNIQUE
Detection: VERY LOW (passive)
EOF
}

execute() {
    log_info "Starting passive reconnaissance on $TARGET..."
    mkdir -p "$OUTPUT_DIR"
    
    local outfile="$OUTPUT_DIR/harvester-${TARGET}-$(date +%Y%m%d).json"
    
    log_exec theHarvester -d "$TARGET" -b "$SOURCES" -f "$outfile" || true
    
    log_info "Results saved to $outfile"
}

main() {
    local TARGET="" OUTPUT_DIR="$HOME/redteam/recon" SOURCES="google,bing,linkedin"
    
    while [[ $# -gt 0 ]]; do
        case $1 in
            -h|--help) usage; exit 0 ;;
            -t|--target) TARGET="$2"; shift 2 ;;
            -o|--output) OUTPUT_DIR="$2"; shift 2 ;;
            -s|--sources) SOURCES="$2"; shift 2 ;;
            *) log_error "Unknown: $1"; exit 1 ;;
        esac
    done
    
    [ -z "$TARGET" ] && { log_error "Target required"; exit 1; }
    validate_target "$TARGET" || exit 1
    execute
}

main "$@"
