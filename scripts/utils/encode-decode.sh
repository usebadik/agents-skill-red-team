#!/usr/bin/env bash
# Script: Encode/Decode
# Role: Application Utility
# Description: Helper for Base64, Hex, and URL encoding/decoding
# Usage: ./encode-decode.sh <encode|decode> <base64|hex|url> <string>

set -euo pipefail

encode_base64() { echo -n "$1" | base64; echo; }
decode_base64() { echo -n "$1" | base64 -d; echo; }

encode_hex() { echo -n "$1" | xxd -p | tr -d '\n'; echo; }
decode_hex() { echo -n "$1" | xxd -r -p; echo; }

encode_url() {
    python3 -c "import urllib.parse; print(urllib.parse.quote('''$1'''))"
}

decode_url() {
    python3 -c "import urllib.parse; print(urllib.parse.unquote('''$1'''))"
}

main() {
    if [ $# -lt 3 ]; then
        echo "Usage: $0 <encode|decode> <base64|hex|url> <string>"
        exit 1
    fi
    
    local action="$1"
    local type="$2"
    local string="$3"
    
    case "$action" in
        "encode")
            case "$type" in
                "base64") encode_base64 "$string" ;;
                "hex") encode_hex "$string" ;;
                "url") encode_url "$string" ;;
                *) echo "Unknown type: $type" ;;
            esac
            ;;
        "decode")
            case "$type" in
                "base64") decode_base64 "$string" ;;
                "hex") decode_hex "$string" ;;
                "url") decode_url "$string" ;;
                *) echo "Unknown type: $type" ;;
            esac
            ;;
        *)
            echo "Unknown action: $action"
            exit 1
            ;;
    esac
}

main "$@"
