#!/usr/bin/env bash
# Script: Verify Transfer
# Role: Exfiltration
# Description: Validate file integrity (hashing)
# Usage: ./verify-transfer.sh <file> <expected_hash>

set -euo pipefail

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

log_success() { echo -e "${GREEN}[PASS]${NC} Hash match: $1"; }
log_fail() { echo -e "${RED}[FAIL]${NC} Hash mismatch. Got $1, expected $2"; }

main() {
    if [ $# -lt 2 ]; then
        echo "Usage: $0 <file> <expected_hash_sha256>"
        exit 1
    fi
    
    local file="$1"
    local expected="$2"
    
    if [ ! -f "$file" ]; then
        echo "File not found: $file"
        exit 1
    fi
    
    local actual=$(sha256sum "$file" | awk '{print $1}')
    
    if [ "$actual" == "$expected" ]; then
        log_success "$actual"
    else
        log_fail "$actual" "$expected"
        exit 1
    fi
}

main "$@"
