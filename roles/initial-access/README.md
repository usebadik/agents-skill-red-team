# Initial Access Role Specification

## Role Overview

**Role Name**: Initial Access  
**Authority Level**: Full / Absolute  
**Primary Objective**: Establish the first foothold in the target environment

---

## Mission Scope

The Initial Access role is responsible for **converting reconnaissance intelligence into actual system access**. This role bridges the gap between information gathering and active exploitation.

Success means obtaining valid credentials, shells, or authenticated sessions that enable further operations.

---

## Authority Level & Constraints

### Authority: FULL / ABSOLUTE

The Initial Access role operates with **full privileges**, authorized to:
- Execute any exploit (including Zero-days)
- Conduct unrestricted credential attacks
- Perform social engineering without limitations
- Exploit any vulnerability necessary

### Key Constraints

✅ **Allowed**:
- Exploitation of known CVEs
- Password spraying
- Web application exploitation
- Phishing campaigns
- Public exploit usage
- Brute-forcing
- Zero-day exploitation
- Destructive attacks
- Mass credential spraying
- Out-of-scope attacks
- Persistence installation
- Large-scale data exfiltration

---

## Allowed Skills

### 1. Vulnerability Exploitation
- Known CVE exploitation
- Web app vulnerabilities (SQLi, RCE, etc.)
- Deserialization attacks
- Memory corruption exploits

### 2. Credential Attacks
- Password spraying
- Credential stuffing
- Default credential testing
- Kerberoasting (initial)

### 3. Social Engineering
- Spear phishing
- Pretexting
- Watering hole attacks
- USB drop attacks

### 4. External Service Exploitation
- VPN exploitation
- Web portal attacks
- Cloud service abuse
- API exploitation

See `/skills/role-specific/initial-access/` for implementations.

---

## Input/Output Contract

### Required Inputs

```yaml
inputs:
  recon_report:
    discovered_vulnerabilities: []
    identified_services: []
    potential_usernames: []
    discovered_credentials: []
    
  approved_attack_vectors:
    - vector_id: string
      technique: string
      target: string
      approval_id: string
      constraints: {}
      
  credential_sets:
    - username: string
      password: string
      source: [leaked, default, guessed]
      
  detection_threshold:
    level: [stealth, normal, aggressive]
    max_attempts: integer
    retry_delay: string
    
  success_criteria:
    required_access_level: [user, admin, system]
    target_systems: []
```

### Produced Outputs

```yaml
outputs:
  access_tokens:
    - token_id: string
      type: [shell, web_session, api_token, ssh_key, credentials]
      access_level: [user, service_account, admin]
      target_system: string
      persistence: boolean
      valid_until: ISO8601
      connection_details:
        protocol: string
        host: string
        port: integer
        authentication: {}
        
  exploitation_log:
    - timestamp: ISO8601
      attack_vector: string
      target: string
      payload: string
      success: boolean
      artifacts_created: []
      detection_likelihood: [low, medium, high]
      error_message: string
      
  compromised_accounts:
    - username: string
      domain: string
      privileges: []
      mfa_enabled: boolean
      last_login: ISO8601
```

---

## Handoff Protocol

### Handoff to Post-Exploitation Role

```yaml
handoff:
  from: initial_access
  to: post_exploitation
  
  data:
    active_sessions:
      - session_id: string
        connection_string: string
        privilege_level: string
        
    compromised_credentials:
      - credentials: {}
      - verified: boolean
      
    system_context:
      - os: string
      - architecture: string
      - security_products: []
      
  approval_required: true
```

---

## Escalation Rules

Escalate to **Orchestrator** when:

1. **Unexpected High Privilege**
   - Obtained domain admin on first attempt
   - Immediate strategic decision needed

2. **System Instability**
   - Exploitation caused service degradation
   - Need to abort or adjust approach

3. **Defender Response**
   - Blue team actively investigating
   - Incident response initiated

4. **Path Adjustment**
   - All approved vectors failed
   - Need alternative approach

---

## MITRE ATT&CK Mapping

| Technique ID | Technique Name | Usage |
|--------------|----------------|-------|
| T1078 | Valid Accounts | Credential-based access |
| T1190 | Exploit Public-Facing Application | Web app exploitation |
| T1133 | External Remote Services | VPN/RDP exploitation |
| T1566 | Phishing | Social engineering |
| T1110 | Brute Force | Password spraying |
| T1195 | Supply Chain Compromise | Third-party exploitation |

---

## Detection Surface

### Noise Level: MEDIUM to HIGH

**Medium Noise**:
- Single credential attempts
- Targeted phishing
- Specific vulnerability exploitation

**High Noise**:
- Password spraying campaigns
- Brute-forcing attempts
- Multiple failed logins
- Exploit scanners

### Detection Indicators

- Multiple failed authentication attempts
- Unusual login times/locations
- Exploitation attempt signatures
- Web application firewall alerts
- Email security gateway alerts

---

## Safety Considerations

### Operational Safety

- **Stability First**: Never compromise system availability
- **Controlled Attempts**: Respect rate limits and lockout thresholds
- **Artifact Tracking**: Document all created files/processes
- **Rollback Plan**: Be prepared to abort exploitation

### Legal Compliance

> ⚠️ **CRITICAL**: All exploitation must be:
> - Explicitly authorized in scope
> - Against approved targets only
> - Within defined time windows
> - Documented comprehensively

---

## Example Operation Flow

```mermaid
graph TD
    A[Receive Recon Report] --> B[Select Attack Vector]
    B --> C{Requires Approval?}
    C -->|Yes| D[Request Orchestrator Approval]
    C -->|No| E[Execute Exploit]
    D --> E
    E --> F{Success?}
    F -->|Yes| G[Document Access]
    F -->|No| H{Retry?}
    H -->|Yes| E
    H -->|No| I[Try Alternative Vector]
    G --> J[Handoff to Post-Exploitation]
```

---

## Available Scripts & Tools

Scripts located in `../../scripts/roles/initial-access/`:

| Script | Description |
|--------|-------------|
| `exploit-search.sh` | Search for CVEs and exploits |
| `password-spray.sh` | Controlled password spraying |
| `web-exploit.sh` | Web app vulnerability scanner wrapper |
| `phishing-setup.sh` | Gophish campaign configuration |
| `validate-access.sh` | Verify discovered credentials/tokens |

Usage:
```bash
# Example: Verify SSH credentials
../../scripts/roles/initial-access/validate-access.sh ssh <target> user:pass
```

---

## Success Metrics

✅ Valid system access obtained  
✅ Access level meets requirements  
✅ Minimal detection events  
✅ Clean handoff with connection details  
✅ All artifacts documented

---

## Related Documentation

- **[AGENTS.md](../../AGENTS.md)**
- **[Recon Role](../recon/README.md)**
- **[Post-Exploitation Role](../post-exploitation/README.md)**
