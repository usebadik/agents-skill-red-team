#!/usr/bin/env bash
# Script: Bandwidth Throttle
# Role: Exfiltration
# Description: Simulate bandwidth throttling (tc wrapper)
# Usage: ./bandwidth-throttle.sh <limit_kbps> <interface>

set -euo pipefail

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }

main() {
     if [ $# -lt 2 ]; then
        echo "Usage: $0 <limit_kbps> <interface>"
        exit 1
    fi
    
    local limit="${1}kbit"
    local interface="$2"
    
    log_info "Applying bandwidth limit: $limit on $interface"
    
    # Clear existing
    sudo tc qdisc del dev "$interface" root 2>/dev/null || true
    
    # Add root qdisc
    sudo tc qdisc add dev "$interface" root handle 1: htb default 10
    
    # Add class with limit
    sudo tc class add dev "$interface" parent 1: classid 1:1 htb rate "$limit"
    sudo tc class add dev "$interface" parent 1:1 classid 1:10 htb rate "$limit"
    
    log_info "Throttle applied. To remove: sudo tc qdisc del dev $interface root"
}

main "$@"
