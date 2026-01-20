#!/usr/bin/env bash
# Script: Campaign Initializer  
# Role: orchestrator
# MITRE ATT&CK: N/A (Orchestration)
# Description: Initialize Red Team campaign with proper structure

set -euo pipefail

readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
readonly ROLE="orchestrator"

source "$PROJECT_ROOT/scripts/utils/logger.sh"

usage() {
    cat << EOF
Usage: $(basename "$0") [OPTIONS]

Description:
    Initialize new Red Team campaign

Options:
    -n, --name          Campaign name (required)
    -t, --targets       Comma-separated targets
    -d, --directory     Campaign directory (default: ~/redteam/campaigns)

EOF
}

create_campaign_structure() {
    log_info "Creating campaign: $CAMPAIGN_NAME"
    
    local camp_dir="$CAMPAIGN_DIR/$CAMPAIGN_NAME"
    mkdir -p "$camp_dir"/{recon,initial-access,post-exploitation,lateral-movement,persistence,exfiltration,logs,reports}
    
    # Create campaign config
    cat > "$camp_dir/campaign.conf" << EOF
# Campaign Configuration
CAMPAIGN_NAME="$CAMPAIGN_NAME"
CREATED=$(date '+%Y-%m-%d %H:%M:%S')
OPERATOR=$(whoami)
TARGETS="$TARGETS"
STATUS=initialized

# Directories
RECON_DIR=$camp_dir/recon
INITIAL_ACCESS_DIR=$camp_dir/initial-access
POST_EXPLOIT_DIR=$camp_dir/post-exploitation
LATERAL_MOVE_DIR=$camp_dir/lateral-movement
PERSISTENCE_DIR=$camp_dir/persistence
EXFIL_DIR=$camp_dir/exfiltration
LOGS_DIR=$camp_dir/logs
REPORTS_DIR=$camp_dir/reports
EOF
    
    # Create scope file
    echo "# Authorized targets for $CAMPAIGN_NAME" > "$camp_dir/scope.txt"
    IFS=',' read -ra ADDR <<< "$TARGETS"
    for target in "${ADDR[@]}"; do
        echo "$target" >> "$camp_dir/scope.txt"
    done
    
    # Create README
    cat > "$camp_dir/README.md" << EOF
# Red Team Campaign: $CAMPAIGN_NAME

**Created**: $(date '+%Y-%m-%d')  
**Operator**: $(whoami)  
**Status**: Initialized

## Targets

\`\`\`
$TARGETS
\`\`\`

## Directory Structure

- \`recon/\` - Reconnaissance results
- \`initial-access/\` - Initial access artifacts
- \`post-exploitation/\` - Post-exploitation data
- \`lateral-movement/\` - Lateral movement logs
- \`persistence/\` - Persistence mechanisms
- \`exfiltration/\` - Exfiltrated data
- \`logs/\` - Operation logs
- \`reports/\` - Final reports

## Usage

\`\`\`bash
cd $camp_dir
export SCOPE_FILE=$(pwd)/scope.txt
\`\`\`

EOF
    
    log_info "✓ Campaign initialized: $camp_dir"
    log_info "Set scope: export SCOPE_FILE=$camp_dir/scope.txt"
}

main() {
    local CAMPAIGN_NAME="" TARGETS="" CAMPAIGN_DIR="$HOME/redteam/campaigns"
    
    while [[ $# -gt 0 ]]; do
        case $1 in
            -n|--name) CAMPAIGN_NAME="$2"; shift 2 ;;
            -t|--targets) TARGETS="$2"; shift 2 ;;
            -d|--directory) CAMPAIGN_DIR="$2"; shift 2 ;;
            *) log_error "Unknown: $1"; exit 1 ;;
        esac
    done
    
    [ -z "$CAMPAIGN_NAME" ] && { log_error "Campaign name required"; exit 1; }
    [ -z "$TARGETS" ] && { log_warn "No targets specified"; TARGETS=""; }
    
    create_campaign_structure
}

main "$@"
