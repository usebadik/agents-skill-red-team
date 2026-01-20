#!/usr/bin/env bash
# Script: Screenshot
# Role: Application Utility
# Description: Capture evidence screenshots
# Usage: ./screenshot.sh [output_name]

set -euo pipefail

EVIDENCE_DIR="${EVIDENCE_DIR:-~/redteam/loot/screenshots}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

check_deps() {
    if ! command -v scrot &> /dev/null; then
        log_error "scrot is not installed. Please install it: sudo apt install scrot"
        exit 1
    fi
}

main() {
    check_deps
    mkdir -p "$EVIDENCE_DIR"
    
    local name="${1:-evidence}"
    local filename="${EVIDENCE_DIR}/${name}_${TIMESTAMP}.png"
    
    log_info "Taking screenshot in 3 seconds..."
    sleep 3
    
    scrot -q 90 "$filename"
    
    log_info "Screenshot saved to: $filename"
}

main "$@"
