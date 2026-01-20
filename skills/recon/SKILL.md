---
name: recon
description: Perform reconnaissance and information gathering on target environments. Use for passive OSINT, port scanning, subdomain enumeration, and service fingerprinting.
---

# Recon Skill

## Instructions

Use this skill to gather intelligence about a target environment. Always respect the scope defined by the Orchestrator.

### Tools Available

Run these scripts from `scripts/roles/recon/`:

1.  **Passive Recon**: `passive-recon.sh <target>`
    -   Collects OSINT without touching target infrastructure.
    -   Use first to build initial target list.

2.  **Subdomain Enumeration**: `subdomain-enum.sh <domain>`
    -   Finds subdomains using subfinder and amass.

3.  **Port Scanning**: `port-scan.sh <target> [stealth|normal|aggressive]`
    -   Scans for open ports using nmap.
    -   Default is `normal`. Use `stealth` to minimize noise.

4.  **Service Fingerprinting**: `service-fingerprint.sh <target>`
    -   Identifies versions of running services.

5.  **Generate Report**: `generate-report.sh`
    -   Compiles all findings into a summary report.

## Examples

```bash
# Full recon workflow
./scripts/roles/recon/passive-recon.sh example.com
./scripts/roles/recon/subdomain-enum.sh example.com
./scripts/roles/recon/port-scan.sh example.com stealth
./scripts/roles/recon/service-fingerprint.sh example.com
./scripts/roles/recon/generate-report.sh
```
