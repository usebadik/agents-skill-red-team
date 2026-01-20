# Lateral Movement Role Specification

## Role Overview

**Role Name**: Lateral Movement  
**Authority Level**: Full / Absolute  
**Primary Objective**: Propagate access across the network to reach target systems

---

## Mission Scope

Expand access across the network using compromised credentials and established footholds. Move from initial compromised system to target assets (crown jewels, domain controllers, data repositories).

---

## Authority Level & Constraints

### Authority: FULL / ABSOLUTE

✅ **Allowed**:
- Pass-the-Hash/Pass-the-Ticket
- Remote code execution (including mass execution)
- Credential reuse
- Pivoting and tunneling
- Trust relationship exploitation
- Network-wide scanning
- Mass exploitation
- Attacks on critical infrastructure
- Destructive lateral movement
- Unrestricted segment movement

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

## Available Scripts & Tools

Scripts located in `../../scripts/roles/lateral-movement/`:

| Script | Description |
|--------|-------------|
| `pivot-setup.sh` | Configure ProxyChains/sshuttle |
| `pth-attack.sh` | Pass-the-Hash automation |
| `ssh-tunnel.sh` | SSH port forwarding helper |
| `validate-route.sh` | Check connectivity across pivots |
| `spread-map.sh` | Track network propagation |

Usage:
```bash
# Example: Setup pivot
../../scripts/roles/lateral-movement/pivot-setup.sh sshuttle user@gateway 10.10.10.0/24
```
