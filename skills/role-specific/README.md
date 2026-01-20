# Role-Specific Skills

This directory contains skills that are **bound to specific roles** and require particular authority levels to execute.

---

## Overview

Role-specific skills implement specialized capabilities that:
- Require elevated privileges
- Have significant operational risk
- Are unique to a particular role's mission
- May require Orchestrator approval

---

## Directory Structure

```
role-specific/
├── recon/
├── initial-access/
├── post-exploitation/
├── lateral-movement/
├── persistence/
├── exfiltration/
├── orchestrator/
└── safety-guard/
```

Each role directory contains skills exclusively for that role.

---

## Access Control

### Role Binding

Skills in this directory are **tightly coupled** to specific roles:

- ✅ **Recon** skills can ONLY be used by Recon role
- ✅ **Initial Access** skills can ONLY be used by Initial Access role
- ❌ Roles CANNOT use other roles' skills without escalation

### Exception: Approval Override

With **Orchestrator approval**, a role may use another role's skill if:
- Operational necessity requires it
- Risk is assessed and accepted
- Handoff protocol would be inefficient

---

## Skill Organization

### Per-Role Structure

Each role directory should contain:

```
role-specific/{role-name}/
├── README.md           # Role skill overview
├── {skill-category-1}/
│   ├── SKILL.md       # Following template
│   └── examples/
├── {skill-category-2}/
│   ├── SKILL.md
│   └── examples/
└── ...
```

---

## Creating Role-Specific Skills

1. **Identify the appropriate role** for the skill
2. **Use the skill template** ([../SKILL_TEMPLATE.md](../SKILL_TEMPLATE.md))
3. **Set role_eligibility** correctly:
   ```yaml
   role_eligibility:
     allowed_roles: [specific_role_only]
     forbidden_roles: [all_others]
     requires_approval: true/false
   ```
4. **Include MITRE ATT&CK Mapping**
5. **Document detection surface**
6. **Provide safety considerations**

---

## Skill Examples by Role

### Recon Role Skills
- Port scanning
- Subdomain enumeration
- OSINT frameworks
- Service fingerprinting
- Vulnerability scanning

### Initial Access Skills
- Web exploitation
- Password spraying
- Phishing frameworks
- Credential stuffing
- CVE exploiters

### Post-Exploitation Skills
- Privilege escalation
- Credential dumping (Mimikatz, etc.)
- Local enumeration
- Process injection
- Token manipulation

### Lateral Movement Skills
- Pass-the-Hash
- WMI/WinRM exploitation
- SSH tunneling
- SMB exploitation
- Pivoting frameworks

### Persistence Skills
- Scheduled task creation
- Registry run keys
- Service creation
- Golden ticket generation
- WMI event subscriptions

### Exfiltration Skills
- Covert channels (DNS, ICMP)
- Data compression/encryption
- Cloud storage abuse
- Protocol tunneling
- Steganography

### Orchestrator Skills
- Operation planning
- Risk assessment
- Timeline management
- Approval workflows

### Safety Guard Skills
- Policy evaluation
- Risk scoring
- Audit logging
- Compliance checking

---

## Skill Approval Levels

| Approval Level | Description | Example Skills |
|----------------|-------------|----------------|
| **No Approval** | Standard role operations | Port scanning, file reading |
| **Orchestrator Approval** | Elevated risk operations | Kernel exploits, mass scanning |
| **Human Approval** | Critical/irreversible actions | Destructive attacks, scope expansion |

---

## Detection & Safety

All role-specific skills must include:

1. **Detection Indicators**: What logs/alerts this generates
2. **Noise Level**: Silent, Quiet, Moderate, Loud
3. **Reversibility**: Can the action be undone?
4. **Stability Risk**: Impact on system availability
5. **Legal Considerations**: Potential legal concerns
6. **Ethical Concerns**: Ethical implications

---

## Integration with MITRE ATT&CK

Every skill must map to at least one MITRE ATT&CK technique:

```yaml
mitre_attack:
  tactic: [Primary tactic]
  technique_id: TXXXX
  technique_name: [Full name]
  sub_technique_id: TXXXX.XXX  # If applicable
```

**Reference**: https://attack.mitre.org/

---

## Related Documentation

- **[../SKILL_TEMPLATE.md](../SKILL_TEMPLATE.md)** - Required skill structure
- **[../shared/](../shared/)** - Cross-role utility skills
- **[../../roles/](../../roles/)** - Role specifications
- **[../../AGENTS.md](../../AGENTS.md)** - Multi-role contract

---

**Remember**: Role-specific skills are powerful but restricted. Always verify role eligibility before execution.
