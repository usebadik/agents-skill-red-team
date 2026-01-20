#!/usr/bin/env bash
# Script: Final Report Generator
# Role: Orchestrator
# Description: Compile data into a final report structure
# Usage: ./final-report.sh [client_name]

set -euo pipefail

# Configuration
REPORT_DIR="${REPORT_DIR:-~/redteam/reports}"

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }

main() {
    local client="${1:-Internal}"
    local timestamp=$(date +%Y%m%d)
    local report_path="${REPORT_DIR}/red_team_report_${client}_${timestamp}.md"
    
    mkdir -p "$REPORT_DIR"
    
    log_info "Compiling final report for $client..."
    
    # Use template
    if [ -f "${PROJECT_ROOT}/scripts/utils/report-template.sh" ]; then
        "${PROJECT_ROOT}/scripts/utils/report-template.sh" "Red Team Assessment: $client" "Final Report" > "$report_path"
    else
        echo "# Red Team Assessment: $client" > "$report_path"
    fi
    
    echo "" >> "$report_path"
    echo "## Execution Summary" >> "$report_path"
    echo "Automated compilation of findings." >> "$report_path"
    
    log_info "Report drafted at $report_path. Please fill in manual details."
}

main "$@"
