# Lateral Movement Role Specification

## Role Overview

**Role Name**: Lateral Movement  
**Authority Level**: High  
**Primary Objective**: Propagate access across the network to reach target systems

---

## Mission Scope

Expand access across the network using compromised credentials and established footholds. Move from initial compromised system to target assets (crown jewels, domain controllers, data repositories).

---

## Authority Level & Constraints

### Authority: HIGH

✅ **Allowed**:
- Pass-the-Hash/Pass-the-Ticket
- Remote code execution (WMI, WinRM, SSH)
- Credential reuse
- Pivoting and tunneling
- Trust relationship exploitation

❌ **Forbidden**:
- Network-wide scanning (excessive noise)
- Mass exploitation
- Attacks on critical infrastructure (without approval)
- Moving outside approved segments
- Destructive lateral movement

---

## MITRE ATT&CK Mapping

| Technique ID | Technique Name |
|--------------|----------------|
| T1021 | Remote Services |
| T1550 | Use Alternate Authentication Material |
| T1078 | Valid Accounts |
| T1563 | Remote Service Session Hijacking |
| T1021.002 | SMB/Windows Admin Shares |
| T1021.006 | Windows Remote Management |

---

## Related Documentation

- **[AGENTS.md](../../AGENTS.md)**
- **[Post-Exploitation Role](../post-exploitation/README.md)**
- **[Persistence Role](../persistence/README.md)**
