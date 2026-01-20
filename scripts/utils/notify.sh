#!/usr/bin/env bash
# Script: Notify
# Role: Application Utility
# Description: Send notifications to Slack/Discord/Teams
# Usage: ./notify.sh "Message" [level]

set -euo pipefail

# Configuration
WEBHOOK_URL="${NOTIFICATION_WEBHOOK:-}"
SOURCE_NAME="${HOSTNAME:-RedTeamAgent}"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

send_discord() {
    local message="$1"
    local level="${2:-info}"
    local color=3447003 # Blue
    
    case "$level" in
        "success") color=3066993 ;; # Green
        "warning") color=16776960 ;; # Yellow
        "error"|"critical") color=15158332 ;; # Red
    esac
    
    if [ -z "$WEBHOOK_URL" ]; then
        log_warn "NOTIFICATION_WEBHOOK not set. Message not sent."
        echo "Message: $message"
        return 1
    fi
    
    curl -H "Content-Type: application/json" \
         -d "{\"username\": \"$SOURCE_NAME\", \"embeds\": [{\"description\": \"$message\", \"color\": $color}]}" \
         "$WEBHOOK_URL"
}

send_slack() {
    local message="$1"
    local level="${2:-info}"
    local color="#36a64f"
    
    case "$level" in
        "warning") color="#warning" ;;
        "error"|"critical") color="#danger" ;;
    esac

     if [ -z "$WEBHOOK_URL" ]; then
        log_warn "NOTIFICATION_WEBHOOK not set. Message not sent."
        echo "Message: $message"
        return 1
    fi

    curl -X POST -H 'Content-type: application/json' \
        --data "{\"text\":\"$message\", \"attachments\":[{\"color\":\"$color\", \"text\":\"$level\"}]}" \
        "$WEBHOOK_URL"
}

main() {
    if [ $# -lt 1 ]; then
        echo "Usage: $0 <message> [level]"
        exit 1
    fi
    
    # Auto-detect platform based on URL structure or generic default
    if [[ "$WEBHOOK_URL" == *"discord"* ]]; then
        send_discord "$1" "${2:-info}"
    elif [[ "$WEBHOOK_URL" == *"slack"* ]]; then
        send_slack "$1" "${2:-info}"
    else
        # Fallback to simple echo if no webhook
        log_info "Notification: [$2] $1"
    fi
}

main "$@"
