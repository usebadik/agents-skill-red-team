#!/usr/bin/env bash
# Script: Report Template
# Role: Application Utility
# Description: Generate Markdown report templates
# Usage: ./report-template.sh [title] [type]

set -euo pipefail

# Colors
GREEN='\033[0;32m'
NC='\033[0m'

main() {
    local title="${1:-Operation Report}"
    local type="${2:-general}"
    local date=$(date +%Y-%m-%d)
    
    cat << EOF
# $title
**Date**: $date
**Type**: $type
**Status**: DRAFT

## Executive Summary
[Brief high-level summary of findings and impact]

## Methodology
- **Tools Used**: [List tools]
- **Target Scope**: [List targets]
- **Timeframe**: [Start - End]

## Findings
### Critical
1. [Finding Title]
   - **Risk**: Critical
   - **Description**: [Details]
   - **Evidence**: [Screenshot/Log]
   - **Remediation**: [Fix]

### High
1. [Finding Title]
   - **Risk**: High
   - **Description**: [Details]

## Evidence Log
| Timestamp | Action | Asset | Result |
|-----------|--------|-------|--------|
| $date | Scan | Target | TCP Open |

## Next Steps
- [ ] Verify finding 1
- [ ] Patch critical issues
- [ ] Re-test

EOF
}

main "$@"
