#!/usr/bin/env bash
# Script: Pivot Setup
# Role: Lateral Movement
# Description: Helper to configure ProxyChains/Sshuttle for pivoting
# Usage: ./pivot-setup.sh <sshuttle|proxychains> <target_ssh> <subnet>

set -euo pipefail

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }

main() {
    if [ $# -lt 3 ]; then
        echo "Usage: $0 <sshuttle|proxychains> <target_ssh_connection> <remote_subnet>"
        echo "Example: ./pivot-setup.sh sshuttle user@gateway 10.10.10.0/24"
        exit 1
    fi
    
    local tool="$1"
    local connection="$2"
    local subnet="$3"
    
    case "$tool" in
        "sshuttle")
            log_info "Starting sshuttle pivot to $subnet via $connection..."
            echo "Running: sshuttle -r $connection $subnet -v"
            sshuttle -r "$connection" "$subnet" -v
            ;;
        "proxychains")
            log_info "To use proxychains, ensure you have a SOCKS proxy open (e.g., via SSH -D 9050)"
            log_info "Then run your command: proxychains nmap ..."
            echo "Current proxychains config:"
            grep -v "^#" /etc/proxychains4.conf | grep "socks"
            ;;
        *)
            echo "Unknown tool: $tool"
            exit 1
            ;;
    esac
}

main "$@"
