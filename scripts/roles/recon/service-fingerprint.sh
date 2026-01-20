#!/usr/bin/env bash
# Script: Service Fingerprint
# Role: Recon
# MITRE: T1595.001
# Description: Active service version detection
# Usage: ./service-fingerprint.sh <target_ip> [ports]

set -euo pipefail

# Configuration
OUTPUT_DIR="${OUTPUT_DIR:-~/redteam/recon/services}"
LOG_FILE="${OUTPUT_DIR}/service_scan.log"

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

check_deps() {
    if ! command -v nmap &> /dev/null; then
        log_error "nmap is not installed."
        exit 1
    fi
}

main() {
    if [ $# -lt 1 ]; then
        echo "Usage: $0 <target_ip> [ports]"
        exit 1
    fi

    local target="$1"
    local ports="${2:--p-}"  # Default to all ports if not specified, usually passed as "-p 80,443" or just "80,443"
    
    # Fix port format if just numbers
    if [[ "$ports" != -* ]]; then
        ports="-p $ports"
    fi
    
    check_deps
    mkdir -p "$OUTPUT_DIR"
    
    log_info "Starting service fingerprinting on $target..."
    log_info "Outputs to $OUTPUT_DIR"

    nmap -sV --version-intensity 5 -O "$ports" -T4 \
         -oN "${OUTPUT_DIR}/scan_${target}.txt" \
         -oX "${OUTPUT_DIR}/scan_${target}.xml" \
         "$target"
    
    log_info "Scan complete. Results saved."
}

main "$@"
