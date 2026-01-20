#!/usr/bin/env bash
# Script: Validate Access
# Role: Initial Access
# Description: Verify if credentials or tokens are valid
# Usage: ./validate-access.sh <type> <target> <creds>

set -euo pipefail

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

log_success() { echo -e "${GREEN}[SUCCESS]${NC} Access Validated: $1"; }
log_fail() { echo -e "${RED}[FAIL]${NC} Access Denied: $1"; }

main() {
    if [ $# -lt 3 ]; then
        echo "Usage: $0 <ssh|smb|winrm> <target> <user:pass>"
        echo "Example: ./validate-access.sh ssh 192.168.1.10 admin:password"
        exit 1
    fi
    
    local type="$1"
    local target="$2"
    local creds="$3"
    local user="${creds%:*}"
    local pass="${creds#*:}"
    
    case "$type" in
        "ssh")
            if sshpass -p "$pass" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=5 "$user@$target" echo "ok" 2>/dev/null | grep -q "ok"; then
                log_success "SSH -> $user@$target"
            else
                log_fail "SSH -> $user@$target"
            fi
            ;;
        "smb")
            if crackmapexec smb "$target" -u "$user" -p "$pass" | grep -q "[+]"; then
                log_success "SMB -> $target ($user)"
            else
                log_fail "SMB -> $target ($user)"
            fi
            ;;
        "winrm")
            if crackmapexec winrm "$target" -u "$user" -p "$pass" | grep -q "[+]"; then
                log_success "WinRM -> $target ($user)"
            else
                log_fail "WinRM -> $target ($user)"
            fi
            ;;
        *)
            echo "Unknown verify type: $type"
            exit 1
            ;;
    esac
}

main "$@"
