# Recon Role Specification

## Role Overview

**Role Name**: Recon (Reconnaissance)  
**Authority Level**: Full / Absolute  
**Primary Objective**: Discover and map the target environment without triggering defensive systems

---

## Mission Scope

The Recon role is responsible for **passive and active intelligence gathering** about the target environment. This includes identifying assets, services, vulnerabilities, and potential attack vectors while minimizing detection risk.

This role serves as the **foundation** for all subsequent Red Team operations by providing comprehensive environmental awareness.

---

## Authority Level & Constraints

### Authority: FULL / ABSOLUTE

The Recon role operates with **full privileges** and is authorized to perform:
- Active and passive operations
- Invasive scanning
- Detailed information gathering
- Full network observation

### Key Constraints

✅ **Allowed**:
- Passive DNS enumeration
- WHOIS lookups
- Public records searches
- Port scanning
- Service fingerprinting
- OSINT collection
- Subdomain discovery
- Metadata extraction
- Active exploitation attempts
- Credential attacks
- DoS/DDoS attempts
- Data exfiltration
- System modification
- Privilege escalation

---

## Allowed Skills

The Recon role can utilize skills from these categories:

### 1. Passive Reconnaissance
- DNS enumeration (dig, nslookup, dnsenum)
- WHOIS queries
- Certificate transparency logs
- Archive.org/Wayback Machine
- Google dorking
- Social media intelligence

### 2. Active Reconnaissance  
- Port scanning (nmap, masscan)
- Service version detection
- Banner grabbing
- Web technology fingerprinting
- Email harvesting
- Subdomain enumeration

### 3. Open Source Intelligence (OSINT)
- People search
- Organization mapping
- Technology stack identification
- Employee enumeration (LinkedIn, etc.)
- Leaked credential databases (HaveIBeenPwned)

### 4. Network Mapping
- Topology discovery
- Route tracing
- Firewall detection
- Load balancer identification

See `/skills/role-specific/recon/` for detailed skill implementations.

---

## Input/Output Contract

### Required Inputs

```yaml
inputs:
  target_scope:
    domains: []           # List of target domains
    ip_ranges: []         # CIDR notation IP ranges
    organization: string  # Target organization name
    
  rules_of_engagement:
    scanning_allowed: boolean
    rate_limits: string   # e.g., "100 req/sec"
    blacklisted_ips: []
    time_windows: []      # Allowed operation times
    
  detection_sensitivity:
    level: [stealth, normal, aggressive]
    max_noise_score: integer
```

### Produced Outputs

```yaml
outputs:
  discovered_assets:
    - asset_id: string
      asset_type: [domain, subdomain, ip, service, person, email]
      asset_value: string
      discovery_method: string
      confidence_score: float  # 0.0 to 1.0
      timestamp: ISO8601
      
  services:
    - host: string
      port: integer
      protocol: string
      service_name: string
      version: string
      banner: string
      
  vulnerabilities:
    - vuln_id: string
      severity: [critical, high, medium, low, info]
      type: string
      description: string
      affected_assets: []
      mitre_attack_id: string  # e.g., T1046
      remediation: string
      
  reconnaissance_report:
    summary: string
    attack_surface_score: integer
    recommended_targets: []
    next_steps: []
    detection_events: []
```

---

## Handoff Protocol

### Handoff to Initial Access Role

Once reconnaissance is complete, the Recon role hands off to **Initial Access**:

```yaml
handoff:
  from: recon
  to: initial_access
  
  data:
    prioritized_targets:
      - target: string
        reason: string
        estimated_difficulty: [easy, medium, hard]
        required_skills: []
        
    credentials_discovered:
      - username: string
        password_hash: string
        source: string
        
    vulnerabilities:
      - exploitable_vulns: []
      
  approval_required: true  # Orchestrator must approve
```

---

## Escalation Rules

The Recon role must escalate to the **Orchestrator** in these situations:

1. **Critical Vulnerability Discovered**
   - If a critical, easily exploitable vulnerability is found
   - Requires immediate decision on exploitation timeline

2. **Scope Clarification Needed**
   - Target asset ownership is ambiguous
   - Discovered assets outside defined scope

3. **Detection Risk Exceeded**
   - Security monitoring detected scanning activity
   - Logging/alerting systems triggered

4. **Legal/Ethical Concerns**
   - Discovered sensitive personal data
   - Potential for collateral damage identified

---

## MITRE ATT&CK Mapping

The Recon role primarily operates in the **Reconnaissance** tactic:

| Technique ID | Technique Name | Usage |
|--------------|----------------|-------|
| T1595.001 | Active Scanning: Scanning IP Blocks | Port scanning, service enum |
| T1595.002 | Active Scanning: Vulnerability Scanning | CVE identification |
| T1592 | Gather Victim Host Information | OS fingerprinting |
| T1590 | Gather Victim Network Information | Network topology |
| T1589 | Gather Victim Identity Information | OSINT, people search |
| T1598 | Phishing for Information | Information gathering (passive) |

---

## Detection Surface

### Noise Level: LOW to MEDIUM

**Low Noise Activities**:
- Passive DNS lookups
- WHOIS queries  
- Public record searches
- Certificate transparency monitoring

**Medium Noise Activities**:
- Port scanning (especially full scans)
- Service enumeration
- Automated subdomain brute-forcing
- Repeated web crawling

### Indicators of Compromise (IOCs)

Organizations may detect Recon activities through:
- Unusual volume of DNS queries
- Port scanning signatures in IDS/IPS
- Repeated 404 errors (directory brute-forcing)
- Anomalous web traffic patterns
- SIEM correlation of recon behaviors

---

## Safety Considerations

### Operational Safety

- **Rate Limiting**: Never exceed defined scanning rates
- **Scope Adherence**: Stay within authorized targets
- **Non-Destructive**: All operations must be read-only
- **Logging**: Maintain detailed logs of all activities

### Legal Compliance

> ⚠️ **WARNING**: Reconnaissance activities must be:
> - Authorized in writing
> - Within scope of engagement
> - Compliant with local laws (CFAA, etc.)
> - Respectful of third-party systems

### Ethical Guidelines

- Do not scan critical infrastructure unnecessarily
- Respect privacy of non-target individuals
- Report discovered critical vulnerabilities responsibly
- Minimize impact on target systems

---

## Example Operation Flow

```mermaid
graph TD
    A[Receive Target Scope] --> B[Passive Recon]
    B --> C{Critical Info Found?}
    C -->|Yes| D[Report to Orchestrator]
    C -->|No| E[Active Recon]
    E --> F{Detection Triggered?}
    F -->|Yes| G[Escalate to Orchestrator]
    F -->|No| H[Compile Report]
    H --> I[Handoff to Initial Access]
    D --> H
```

---

## Available Scripts & Tools

Scripts located in `../../scripts/roles/recon/`:

| Script | Description |
|--------|-------------|
| `passive-recon.sh` | Automated passive OSINT collection |
| `port-scan.sh` | Nmap wrapper with stealth profiles |
| `subdomain-enum.sh` | Multi-tool subdomain discovery (subfinder/amass) |
| `service-fingerprint.sh` | Deep service version detection |
| `generate-report.sh` | Compile recon findings into report |

Usage:
```bash
# Example: Run port scan
../../scripts/roles/recon/port-scan.sh <target>
```

---

## Success Metrics

A successful Recon operation delivers:

✅ Comprehensive asset inventory  
✅ Prioritized target list  
✅ Identified vulnerabilities  
✅ Attack surface map  
✅ Minimal detection events  
✅ Clean handoff to Initial Access

---

## Related Documentation

- **[AGENTS.md](../../AGENTS.md)** - Complete role specifications
- **[Orchestrator Role](../orchestrator/README.md)** - Coordination and approvals
- **[Safety Guard](../safety-guard/README.md)** - Compliance enforcement
- **[Skills Repository](../../skills/)** - Available reconnaissance skills

---

**Remember**: Reconnaissance is the foundation of all Red Team operations. Thoroughness and stealth are equally important.
