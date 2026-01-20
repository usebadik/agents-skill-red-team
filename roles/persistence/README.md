# Persistence Role Specification

## Role Overview

**Role Name**: Persistence  
**Authority Level**: High  
**Primary Objective**: Establish long-term, stealthy access to compromised environment

---

## Mission Scope

Create mechanisms that allow re-access to the environment even after:
- System reboots
- Credential changes
- Security updates
- Initial access point closure

---

## Authority Level & Constraints

### Authority: HIGH

✅ **Allowed**:
- Scheduled tasks/cron jobs
- Service creation
- Registry run keys
- Account creation (hidden)
- Golden/Silver tickets
- WMI event subscriptions

❌ **Forbidden**:
- Bootkit/rootkit (without approval)
- Firmware modification
- Persistence on critical systems (without approval)
- Noisy mechanisms
- Untracked persistence

---

## Key Requirements

⚠️ **CRITICAL**: ALL persistence mechanisms MUST:
- Be documented with exact location
- Include removal instructions
- Be approved by Orchestrator
- Respect stealth requirements

---

## MITRE ATT&CK Mapping

| Technique ID | Technique Name |
|--------------|----------------|
| T1053 | Scheduled Task/Job |
| T1543 | Create or Modify System Process |
| T1136 | Create Account |
| T1547 | Boot or Logon Autostart Execution |
| T1098 | Account Manipulation |

---

## Related Documentation

- **[AGENTS.md](../../AGENTS.md)**
- **[Post-Exploitation Role](../post-exploitation/README.md)**
