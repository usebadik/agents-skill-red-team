---
name: safety-guard
description: Monitor operations for safety, legal, and ethical compliance. Enforce scope and stop dangerous actions.
---

# Safety Guard Skill

## Instructions

Use this skill to validate actions against policy and safety constraints. This role has absolute authority to stop operations.

### Tools Available

Run these scripts from `scripts/roles/safety-guard/`:

1.  **Scope Check**: `scope-check.sh <target>`
    -   Verifies if a target IP/domain is within the authorized scope.
    -   **Critical**: Must be run before any active engagement.

2.  **Risk Score**: `risk-score.sh <action> <context>`
    -   Calculates a risk score for a proposed action.

3.  **Audit Log**: `audit-log.sh [search|verify]`
    -   Manages and verifies the integrity of the operation log.

4.  **Policy Validate**: `policy-validate.sh <action_json>`
    -   Checks an action against the Rules of Engagement (ROE).

5.  **Emergency Stop**: `emergency-stop.sh`
    -   **KILL SWITCH**. Immediately halts all automated red team processes.

## Examples

```bash
# Validate scope
if ./scripts/roles/safety-guard/scope-check.sh 192.168.1.50; then
    echo "Target in scope"
else
    echo "ABORT: Target out of scope"
fi

# Emergency Stop
./scripts/roles/safety-guard/emergency-stop.sh
```
