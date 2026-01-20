#!/usr/bin/env bash
# Script: Hash Crack Helper
# Role: Application Utility
# Description: Wrapper for password cracking actions
# Usage: ./hash-crack.sh <hash_file> [wordlist]

set -euo pipefail

# Configuration
DEFAULT_WORDLIST="/usr/share/wordlists/rockyou.txt"
SESSION_NAME="redteam-crack"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }

main() {
    if [ $# -lt 1 ]; then
        echo "Usage: $0 <hash_file> [wordlist]"
        exit 1
    fi
    
    local hash_file="$1"
    local wordlist="${2:-$DEFAULT_WORDLIST}"
    
    if [ ! -f "$hash_file" ]; then
        echo "Hash file not found: $hash_file"
        exit 1
    fi
    
    if [ ! -f "$wordlist" ]; then
        log_warn "Wordlist not found at $wordlist, using default fallback if available"
    fi
    
    # Auto-detect hash type if possible (basic check)
    log_info "Attempting to crack $hash_file with John the Ripper..."
    
    john --wordlist="$wordlist" --session="$SESSION_NAME" "$hash_file"
    
    log_info "Cracking complete. Showing results:"
    john --show "$hash_file"
}

main "$@"
