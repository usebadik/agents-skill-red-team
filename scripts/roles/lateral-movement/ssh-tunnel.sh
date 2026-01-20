#!/usr/bin/env bash
# Script: SSH Tunnel Helper
# Role: Lateral Movement
# MITRE: T1572
# Description: Automate SSH port forwarding commands
# Usage: ./ssh-tunnel.sh <local|remote|dynamic> ...args

set -euo pipefail

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }

main() {
    if [ $# -lt 2 ]; then
        echo "Usage:"
        echo "  $0 local <local_port> <remote_host> <remote_port> <gateway>"
        echo "  $0 remote <remote_port> <local_host> <local_port> <gateway>"
        echo "  $0 dynamic <socks_port> <gateway>"
        exit 1
    fi

    local type="$1"
    
    case "$type" in
        "local")
            # Local Port Forwarding: Access remote service locally
            # ssh -L 8080:10.0.0.5:80 user@gateway
            local lport="$2"
            local rhost="$3"
            local rport="$4"
            local gateway="$5"
            log_info "Starting Local Forward: localhost:$lport -> $rhost:$rport via $gateway"
            ssh -N -L "${lport}:${rhost}:${rport}" "$gateway"
            ;;
        "remote")
            # Remote Port Forwarding: Expose local service to remote
            # ssh -R 8080:localhost:80 user@gateway
            local rport="$2"
            local lhost="$3"
            local lport="$4"
            local gateway="$5"
            log_info "Starting Remote Forward: $gateway:$rport -> $lhost:$lport"
            ssh -N -R "${rport}:${lhost}:${lport}" "$gateway"
            ;;
        "dynamic")
            # Dynamic Forwarding (SOCKS Proxy)
            # ssh -D 9050 user@gateway
            local socksport="$2"
            local gateway="$3"
            log_info "Starting Dynamic Forward (SOCKS) on port $socksport via $gateway"
            ssh -N -D "$socksport" "$gateway"
            ;;
        *)
            echo "Unknown tunnel type: $type"
            exit 1
            ;;
    esac
}

main "$@"
