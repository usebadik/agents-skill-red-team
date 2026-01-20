---
name: orchestrator
description: Coordinate overall red team operations, manage timelines, and approve high-risk actions.
---

# Orchestrator Skill

## Instructions

Use this skill to manage the campaign. The Orchestrator is the central decision maker.

### Tools Available

Run these scripts from `scripts/roles/orchestrator/`:

1.  **Campaign Init**: `campaign-init.sh <campaign_name>`
    -   Sets up directory structure and initial logs for a new operation.

2.  **Status Check**: `status-check.sh`
    -   Aggregates status from all other roles.

3.  **Approve Action**: `approve-action.sh <request_id> [approve|deny] <reason>`
    -   Logs an approval decision for a high-risk action.

4.  **Generate Timeline**: `generate-timeline.sh`
    -   Creates a chronological timeline of all logged events.

5.  **Final Report**: `final-report.sh`
    -   Generates the comprehensive final report for the engagement.

## Examples

```bash
# Initialize campaign
./scripts/roles/orchestrator/campaign-init.sh operation-red-storm

# Approve a dangerous action
./scripts/roles/orchestrator/approve-action.sh REQ-001 approve "Risk acceptable within scope"
```
