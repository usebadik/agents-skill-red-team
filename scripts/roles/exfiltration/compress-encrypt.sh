#!/usr/bin/env bash
# Script: Compress and Encrypt Data
# Role: exfiltration
# MITRE ATT&CK: T1560 - Archive Collected Data
# Description: Compress and encrypt data for exfiltration

set -euo pipefail

readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
readonly ROLE="exfiltration"
readonly MITRE_TECHNIQUE="T1560"
readonly REQUIRES_APPROVAL=false

source "$PROJECT_ROOT/scripts/utils/logger.sh"

usage() {
    cat << EOF
Usage: $(basename "$0") [OPTIONS] <input_dir>

Description:
    Compress and encrypt data for secure exfiltration

Options:
    -i, --input         Input directory/file
    -o, --output        Output archive (default: data.7z)
    -p, --password      Encryption password

MITRE ATT&CK: $MITRE_TECHNIQUE
Detection: LOW
EOF
}

execute() {
    log_info "Compressing and encrypting: $INPUT"
    
    7z a -p"$PASSWORD" -mhe=on "$OUTPUT" "$INPUT"
    
    local size=$(du -h "$OUTPUT" | cut -f1)
    log_info "Archive created: $OUTPUT ($size)"
    log_info "Encrypted: Yes"
}

main() {
    local INPUT="" OUTPUT="data-$(date +%Y%m%d).7z" PASSWORD=""
    
    while [[ $# -gt 0 ]]; do
        case $1 in
            -i|--input) INPUT="$2"; shift 2 ;;
            -o|--output) OUTPUT="$2"; shift 2 ;;
            -p|--password) PASSWORD="$2"; shift 2 ;;
            *) INPUT="$1"; shift ;;
        esac
    done
    
    [ -z "$INPUT" ] && { log_error "Input required"; exit 1; }
    [ -z "$PASSWORD" ] && { log_error "Password required for encryption"; exit 1; }
    
    execute
}

main "$@"
