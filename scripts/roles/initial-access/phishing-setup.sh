#!/usr/bin/env bash
# Script: Phishing Setup
# Role: Initial Access
# MITRE: T1566
# Description: Helper to configure Gophish campaigns
# Usage: ./phishing-setup.sh <campaign_name>

set -euo pipefail

# Configuration
CAMPAIGN_DIR="${CAMPAIGN_DIR:-~/redteam/initial-access/phishing}"
GOPHISH_BIN="${GOPHISH_BIN:-/opt/gophish/gophish}"

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }

main() {
    if [ $# -lt 1 ]; then
        echo "Usage: $0 <campaign_name>"
        exit 1
    fi
    
    local name="$1"
    mkdir -p "${CAMPAIGN_DIR}/${name}"
    
    log_info "Setting up phishing campaign: $name"
    
    # Create templates
    cat > "${CAMPAIGN_DIR}/${name}/email_template.html" << EOF
<html>
<body>
    <p>Dear User,</p>
    <p>Important update required. Click <a href="{{.URL}}">here</a>.</p>
</body>
</html>
EOF
    
    log_info "Created email template at ${CAMPAIGN_DIR}/${name}/email_template.html"
    log_info "To launch Gophish:"
    echo "  cd $(dirname "$GOPHISH_BIN") && sudo ./gophish"
    log_info "Access Setup UI at https://localhost:3333"
}

main "$@"
