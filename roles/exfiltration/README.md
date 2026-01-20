# Exfiltration Role Specification

## Role Overview

**Role Name**: Exfiltration  
**Authority Level**: Medium  
**Primary Objective**: Extract data from target environment without detection

---

## Mission Scope

Securely and covertly transfer target data from compromised systems to attacker-controlled infrastructure. Balance speed, stealth, and data integrity.

---

## Authority Level & Constraints

### Authority: MEDIUM

✅ **Allowed**:
- Data compression/encryption
- Covert channels (DNS, ICMP, HTTPS)
- Cloud storage abuse
- Protocol tunneling
- Steganography

❌ **Forbidden**:
- Mass exfiltration (bandwidth abuse)
- Unencrypted transfer
- Unapproved destinations
- Exfiltration of protected data (without approval)
- Destructive cleanup

---

## Key Requirements

🔐 **MANDATORY**:
- All data MUST be encrypted in transit
- Only approved exfiltration channels
- Respect bandwidth limits
- Track all exfiltrated data

---

## MITRE ATT&CK Mapping

| Technique ID | Technique Name |
|--------------|----------------|
| T1041 | Exfiltration Over C2 Channel |
| T1048 | Exfiltration Over Alternative Protocol |
| T1567 | Exfiltration Over Web Service |
| T1020 | Automated Exfiltration |
| T1030 | Data Transfer Size Limits |

---

## Related Documentation

- **[AGENTS.md](../../AGENTS.md)**
- **[Lateral Movement Role](../lateral-movement/README.md)**
