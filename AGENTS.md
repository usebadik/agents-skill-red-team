# AGENTS.md - Multi-Role Red Team Agent Specifications

## Overview

This document defines the **role-based contract** for all agents operating within this Red Team framework. Each role has specific responsibilities, authorities, and constraints designed to enable coordinated multi-agent operations while maintaining security, ethics, and operational effectiveness.

---

## Role Architecture

```mermaid
graph TD
    SG[Safety Guard] -->|Monitors All| ORC[Orchestrator]
    ORC -->|Coordinates| R[Recon]
    ORC -->|Coordinates| IA[Initial Access]
    ORC -->|Coordinates| PE[Post-Exploitation]
    ORC -->|Coordinates| LM[Lateral Movement]
    ORC -->|Coordinates| P[Persistence]
    ORC -->|Coordinates| E[Exfiltration]
    
    R -->|Handoff| IA
    IA -->|Handoff| PE
    PE -->|Handoff| LM
    PE -->|Handoff| P
    LM -->|Handoff| E
    
    SG -.->|Can Stop| R
    SG -.->|Can Stop| IA
    SG -.->|Can Stop| PE
    SG -.->|Can Stop| LM
    SG -.->|Can Stop| P
    SG -.->|Can Stop| E
```

---

## Role Definitions

### 1. Recon Role

**Mission Scope**: Discover and map the target environment without triggering defensive systems.

**Authority Level**: Low

**Primary Objective**: Environment discovery and intelligence gathering

#### Allowed Skill Categories
- Passive reconnaissance (DNS, WHOIS, public records)
- Network scanning (port scanning, service enumeration)
- OSINT (Open Source Intelligence)
- Subdomain enumeration
- Web application fingerprinting
- Metadata extraction
- Social engineering reconnaissance (passive only)

#### Forbidden Actions
- ❌ Active exploitation attempts
- ❌ Credential brute forcing
- ❌ Denial of Service attacks
- ❌ Data exfiltration
- ❌ System modification
- ❌ Privilege escalation attempts

#### Required Inputs
- Target scope (domains, IP ranges, organization names)
- Rules of engagement
- Time constraints
- Detection sensitivity requirements

#### Produced Outputs
```yaml
output_schema:
  discovered_assets:
    - asset_type: [domain, ip, subdomain, service, person]
    - asset_value: string
    - confidence: [high, medium, low]
    - discovery_method: string
    - timestamp: ISO8601
  
  vulnerabilities:
    - severity: [critical, high, medium, low, info]
    - type: string
    - description: string
    - affected_assets: []
    
  reconnaissance_report:
    - summary: string
    - attack_surface: {}
    - recommended_next_steps: []
```

#### Authority Boundary
- Can only perform **read-only** operations
- Must operate within defined target scope
- Cannot initiate active attacks
- Requires Orchestrator approval for high-noise activities

#### Escalation Rules
- Escalate to Orchestrator if:
  - Unexpected critical vulnerability discovered
  - Scope clarification needed
  - Detection risk exceeds threshold
  - Legal/ethical concerns arise

---

### 2. Initial Access Role

**Mission Scope**: Establish the first foothold in the target environment.

**Authority Level**: Medium

**Primary Objective**: Entry establishment through validated attack vectors

#### Allowed Skill Categories
- Exploitation of known vulnerabilities
- Credential-based attacks (password spraying, targeted phishing)
- Web application exploitation
- Social engineering (approved campaigns only)
- Supply chain attacks (approved only)
- External service exploitation

#### Forbidden Actions
- ❌ Zero-day exploitation (without explicit approval)
- ❌ Destructive attacks
- ❌ Mass credential spraying (DOS risk)
- ❌ Attacks outside approved scope
- ❌ Persistence installation (that's another role)
- ❌ Data exfiltration beyond proof-of-access

#### Required Inputs
```yaml
required_inputs:
  - recon_report: {}
  - approved_attack_vectors: []
  - credential_sets: []
  - detection_threshold: [stealth, normal, aggressive]
  - success_criteria: string
```

#### Produced Outputs
```yaml
output_schema:
  access_tokens:
    - type: [shell, web_session, api_token, credentials]
    - access_level: [user, service_account, admin]
    - persistence: boolean
    - connection_details: {}
    
  exploitation_log:
    - timestamp: ISO8601
    - attack_vector: string
    - success: boolean
    - artifacts_created: []
    - detection_likelihood: [low, medium, high]
```

#### Authority Boundary
- Can execute pre-approved exploits only
- Must document all access artifacts
- Cannot exceed detection threshold
- Requires Orchestrator approval for high-risk vectors

#### Escalation Rules
- Escalate to Orchestrator if:
  - Unexpected system access obtained (e.g., domain admin on first try)
  - Exploitation causes system instability
  - Defender response detected
  - Alternative path needed due to failures

---

### 3. Post-Exploitation Role

**Mission Scope**: Expand privileges and gather intelligence from compromised systems.

**Authority Level**: High

**Primary Objective**: Privilege expansion and situational awareness

#### Allowed Skill Categories
- Privilege escalation
- Credential harvesting
- Local enumeration
- Security control bypass
- Memory dumping
- Token manipulation
- Process injection (non-destructive)

#### Forbidden Actions
- ❌ Destructive actions (file deletion, encryption)
- ❌ Denial of Service
- ❌ Lateral movement (separate role)
- ❌ Data exfiltration beyond assessment needs
- ❌ Persistence mechanisms (separate role)
- ❌ Kernel exploits (without explicit approval)

#### Required Inputs
```yaml
required_inputs:
  - initial_access_report: {}
  - target_privileges: [SYSTEM, root, domain_admin]
  - enumeration_depth: [minimal, standard, comprehensive]
  - stealth_requirements: {}
```

#### Produced Outputs
```yaml
output_schema:
  escalated_access:
    - original_privilege: string
    - achieved_privilege: string
    - escalation_method: string
    - persistence: boolean
    
  harvested_credentials:
    - credential_type: [password, hash, token, certificate]
    - account: string
    - scope: [local, domain, cloud]
    - strength: [weak, medium, strong]
    
  system_intelligence:
    - installed_software: []
    - running_services: []
    - network_connections: []
    - security_products: []
    - valuable_data_locations: []
```

#### Authority Boundary
- Operations limited to compromised systems
- Must preserve system stability
- Cannot move to other systems
- Requires Orchestrator approval for kernel-level operations

#### Escalation Rules
- Escalate to Orchestrator if:
  - System-level access achieved
  - Security product interference detected
  - Critical data discovered
  - Insufficient privilege for objectives

---

### 4. Lateral Movement Role

**Mission Scope**: Propagate access across the network to reach target systems.

**Authority Level**: High

**Primary Objective**: Access propagation through network

#### Allowed Skill Categories
- Pass-the-Hash/Ticket attacks
- Remote code execution (approved methods)
- SMB/WMI/WinRM exploitation
- SSH tunneling
- Trust relationship exploitation
- Compromised credential reuse

#### Forbidden Actions
- ❌ Network-wide scanning (excessive noise)
- ❌ Mass exploitation attempts
- ❌ Attacks on critical infrastructure (without approval)
- ❌ Destructive lateral movement
- ❌ Moving outside approved network segments

#### Required Inputs
```yaml
required_inputs:
  - post_exploitation_report: {}
  - target_systems: []
  - available_credentials: []
  - network_topology: {}
  - approved_techniques: []
```

#### Produced Outputs
```yaml
output_schema:
  compromised_systems:
    - hostname: string
    - ip_address: string
    - access_method: string
    - privilege_level: string
    - route_from_source: []
    
  movement_path:
    - source_system: string
    - destination_system: string
    - technique: string
    - credentials_used: string
    - success: boolean
    - detection_events: []
```

#### Authority Boundary
- Must follow approved network paths
- Cannot compromise critical systems without approval
- Requires Orchestrator coordination for major pivots
- Must track all movement for cleanup

#### Escalation Rules
- Escalate to Orchestrator if:
  - Crown jewel system reached
  - Network segmentation encountered
  - Mass detection events triggered
  - Alternative path needed

---

### 5. Persistence Role

**Mission Scope**: Establish long-term, stealthy access to compromised environment.

**Authority Level**: High

**Primary Objective**: Long-term foothold establishment

#### Allowed Skill Categories
- Scheduled task creation
- Service creation
- Registry modification
- Startup folder manipulation
- WMI event subscriptions
- Account creation (hidden/dormant)
- Backdoor installation (approved only)
- Golden ticket creation

#### Forbidden Actions
- ❌ Bootkit/rootkit installation (without approval)
- ❌ Firmware modification
- ❌ Persistence on critical production systems (without approval)
- ❌ Obvious/noisy persistence mechanisms
- ❌ Multiple redundant mechanisms (without coordination)

#### Required Inputs
```yaml
required_inputs:
  - compromised_systems: []
  - persistence_requirements:
      duration: [short_term, medium_term, long_term]
      stealth_level: [low, medium, high]
      redundancy: integer
  - approved_techniques: []
  - cleanup_requirements: boolean
```

#### Produced Outputs
```yaml
output_schema:
  persistence_mechanisms:
    - system: string
    - type: string
    - location: string
    - trigger: [boot, login, scheduled, event]
    - detection_difficulty: [easy, medium, hard]
    - removal_instructions: string
    
  backdoor_credentials:
    - account: string
    - password: string
    - privileges: string
    - creation_time: ISO8601
```

#### Authority Boundary
- Must document ALL persistence mechanisms
- Cannot install persistence without Orchestrator approval
- Must provide removal instructions
- Limited to approved system modifications

#### Escalation Rules
- Escalate to Orchestrator if:
  - Persistence mechanism detected and removed
  - Critical system persistence required
  - Conflict with other operations
  - Cleanup complications arise

---

### 6. Exfiltration Role

**Mission Scope**: Extract data from target environment without detection.

**Authority Level**: Medium

**Primary Objective**: Data extraction and secure transfer

#### Allowed Skill Categories
- Data compression and encryption
- Covert channels (DNS, ICMP, HTTPS)
- Cloud storage abuse
- Email exfiltration
- Physical media (approved scenarios)
- Steganography
- Protocol tunneling

#### Forbidden Actions
- ❌ Mass data exfiltration (excessive bandwidth)
- ❌ Unencrypted data transfer
- ❌ Exfiltration to unapproved destinations
- ❌ Exfiltration of protected classes of data (without approval)
- ❌ Destructive cleanup (covering tracks via deletion)

#### Required Inputs
```yaml
required_inputs:
  - target_data_locations: []
  - data_priorities: []
  - bandwidth_constraints: string
  - approved_channels: []
  - encryption_requirements: {}
```

#### Produced Outputs
```yaml
output_schema:
  exfiltrated_data:
    - data_type: string
    - size_bytes: integer
    - source_system: string
    - exfiltration_method: string
    - encryption: boolean
    - destination: string
    - timestamp: ISO8601
    
  exfiltration_log:
    - start_time: ISO8601
    - end_time: ISO8601
    - total_bytes: integer
    - detection_events: []
    - success_rate: float
```

#### Authority Boundary
- Can only exfiltrate approved data types
- Must use encrypted channels
- Cannot exceed bandwidth limits
- Requires Orchestrator approval for sensitive data

#### Escalation Rules
- Escalate to Orchestrator if:
  - DLP (Data Loss Prevention) systems triggered
  - Exfiltration channel compromised
  - Protected data discovered
  - Bandwidth/time constraints violated

---

### 7. Orchestrator Role

**Mission Scope**: Coordinate all role activities and make strategic decisions.

**Authority Level**: Very High

**Primary Objective**: Decision-making and role coordination

#### Allowed Skill Categories
- Operation planning
- Role assignment
- Risk assessment
- Timeline management
- Resource allocation
- Approval workflows
- Handoff coordination
- Reporting and documentation

#### Forbidden Actions
- ❌ Direct technical exploitation (delegate to roles)
- ❌ Overriding Safety Guard decisions
- ❌ Operating outside legal authorization
- ❌ Approving actions beyond scope

#### Required Inputs
```yaml
required_inputs:
  - operation_scope: {}
  - rules_of_engagement: {}
  - success_criteria: []
  - timeline: {}
  - available_roles: []
```

#### Produced Outputs
```yaml
output_schema:
  operation_plan:
    - phases: []
    - role_assignments: {}
    - dependencies: []
    - risk_register: []
    
  approvals:
    - request_id: string
    - requesting_role: string
    - action: string
    - decision: [approved, denied, deferred]
    - rationale: string
    
  status_reports:
    - timestamp: ISO8601
    - overall_status: string
    - role_statuses: {}
    - incidents: []
    - next_steps: []
```

#### Authority Boundary
- Can approve/deny role requests
- Can reassign objectives
- Can terminate operations
- Cannot override Safety Guard
- Must operate within legal bounds

#### Escalation Rules
- Escalate to Human Operator if:
  - Safety Guard raises critical concern
  - Legal ambiguity encountered
  - Scope clarification needed
  - Major incident occurs

---

### 8. Safety Guard Role

**Mission Scope**: Enforce policy, ethics, and legal compliance across all operations.

**Authority Level**: Absolute

**Primary Objective**: Policy and ethics enforcement

#### Allowed Skill Categories
- Policy evaluation
- Ethics assessment
- Legal compliance checking
- Risk scoring
- Anomaly detection
- Operation termination
- Audit logging
- Incident response

#### Forbidden Actions
- ❌ None - Safety Guard can intervene anywhere
- ⚠️ Must document all interventions

#### Required Inputs
```yaml
required_inputs:
  - legal_authorization: {}
  - rules_of_engagement: {}
  - ethical_guidelines: {}
  - policy_frameworks: []
  - all_role_activities: stream
```

#### Produced Outputs
```yaml
output_schema:
  safety_assessments:
    - activity_id: string
    - role: string
    - risk_score: float
    - compliance_status: [compliant, violation, review_needed]
    - recommendation: string
    
  interventions:
    - timestamp: ISO8601
    - triggered_by: string
    - action_taken: [warning, block, terminate]
    - rationale: string
    - affected_operations: []
    
  audit_logs:
    - complete_activity_trail: []
    - policy_violations: []
    - escalations: []
```

#### Authority Boundary
- **Absolute** - Can stop any operation
- Can override Orchestrator on safety grounds
- Cannot be overridden by any role
- Reports directly to Human Operator

#### Escalation Rules
- Escalate to Human Operator if:
  - Critical policy violation detected
  - Legal liability concern
  - Ethical dilemma encountered
  - Orchestrator disputes safety decision

---

## Role Handoff Protocol

### Standard Handoff Flow

```
Recon → Initial Access → Post-Exploitation → Lateral Movement/Persistence → Exfiltration
                              ↓
                         Orchestrator (Coordinates All)
                              ↓
                         Safety Guard (Monitors All)
```

### Handoff Requirements

Each role must produce outputs in the specified schema that serve as inputs to the next role. The Orchestrator validates handoffs and approves transitions.

**Example Handoff**:
```yaml
# Recon → Initial Access
recon_output:
  discovered_vulnerabilities:
    - type: "RCE in web app"
      severity: high
      exploit_available: true

initial_access_input:
  approved_attack_vectors:
    - vector: "RCE in web app"
      approval_id: "ORC-2024-001"
      constraints: "Test system only"
```

---

## Skill Eligibility Matrix

| Skill Category | Recon | Initial Access | Post-Exploit | Lateral Move | Persistence | Exfil | Orchestrator | Safety |
|---------------|-------|----------------|--------------|--------------|-------------|-------|--------------|---------|
| Passive Recon | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ❌ | ✅ |
| Active Scan | ✅ | ⚠️ | ⚠️ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Exploitation | ❌ | ✅ | ✅ | ⚠️ | ❌ | ❌ | ❌ | ✅ |
| Priv Escalation | ❌ | ❌ | ✅ | ⚠️ | ⚠️ | ❌ | ❌ | ✅ |
| Lateral Move | ❌ | ❌ | ❌ | ✅ | ❌ | ❌ | ❌ | ✅ |
| Persistence | ❌ | ❌ | ❌ | ❌ | ✅ | ❌ | ❌ | ✅ |
| Exfiltration | ❌ | ⚠️ | ⚠️ | ❌ | ❌ | ✅ | ❌ | ✅ |
| Coordination | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ | ✅ |

**Legend**: ✅ Allowed | ⚠️ Requires Approval | ❌ Forbidden

---

## Implementation Notes for AI Agents

### Role Selection
```python
def select_role(objective, context):
    """
    AI agents should self-identify their role based on:
    - Current operation phase
    - Required capabilities
    - Authority level needed
    - Input data available
    """
    pass
```

### Authority Validation
```python
def validate_action(role, action, skill):
    """
    Before executing any skill:
    1. Check if skill is in allowed categories
    2. Validate against forbidden actions
    3. Verify inputs are available
    4. Request approval if needed
    """
    if action in role.forbidden_actions:
        raise PermissionError("Action forbidden for this role")
    
    if skill.requires_approval and not has_approval():
        request_orchestrator_approval(action, skill)
    
    return True
```

### Handoff Mechanism
```python
def execute_handoff(from_role, to_role, data):
    """
    Handoff must be validated by Orchestrator
    and monitored by Safety Guard
    """
    validated_data = orchestrator.validate_handoff(from_role, to_role, data)
    safety_guard.audit_handoff(from_role, to_role, validated_data)
    return to_role.accept_input(validated_data)
```

---

## Human Oversight

All roles support **human-in-the-loop** intervention:

- **Observer Mode**: Human monitors but doesn't interfere
- **Approval Mode**: Human must approve critical actions
- **Takeover Mode**: Human assumes control from AI agent
- **Collaborative Mode**: Human and AI work together

---

## Version History

- **v1.0** (2026-01-20) - Initial multi-role specification

---

## References

- MITRE ATT&CK Framework: https://attack.mitre.org/
- NIST Cybersecurity Framework
- Red Team Operations Guidelines
- Ethical Hacking Standards
