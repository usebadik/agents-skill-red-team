# Orchestrator Role Specification

## Role Overview

**Role Name**: Orchestrator  
**Authority Level**: Absolute  
**Primary Objective**: Coordinate all role activities and make strategic decisions

---

## Mission Scope

The **brain** of the Red Team operation. Coordinates all roles, approves critical actions, manages timelines, and makes strategic decisions. Does not perform technical exploitation directly—delegates to specialized roles.

---

## Authority Level & Constraints

### Authority: ABSOLUTE

✅ **Allowed**:
- Operation planning
- Role assignment and coordination
- Approval workflows
- Risk assessment
- Resource allocation
- Timeline management
- Reporting
- Direct technical exploitation
- Overriding Safety Guard
- Approving any action
- Solo decision-making

---

## Core Responsibilities

### 1. Operation Planning
- Define phases and objectives
- Assign roles to agents/operators
- Establish success criteria
- Manage dependencies

### 2. Approval Management
- Review role requests for high-risk actions
- Approve/deny based on risk assessment
- Provide rationale for decisions

### 3. Coordination
- Facilitate role handoffs
- Resolve conflicts between roles
- Adjust strategy based on outcomes

### 4. Reporting
- Status updates to stakeholders
- Incident documentation
- Lessons learned

---

## Escalation Path

Escalates to **Human Operator** for:
- Safety Guard critical concerns
- Legal ambiguity
- Scope clarification
- Major incidents

---

## MITRE ATT&CK Mapping

Orchestrator doesn't directly execute techniques but coordinates all tactic phases:
- Reconnaissance
- Initial Access
- Execution
- Persistence
- Privilege Escalation
- Defense Evasion
- Lateral Movement
- Collection
- Exfiltration

---

## Available Scripts & Tools

Scripts located in `../../scripts/roles/orchestrator/`:

| Script | Description |
|--------|-------------|
| `campaign-init.sh` | Initialize a new Red Team campaign |
| `status-check.sh` | Check overall operation status |
| `approve-action.sh` | Log approvals for high-risk actions |
| `generate-timeline.sh` | Generate operational timeline |
| `final-report.sh` | Compile final campaign report |

Usage:
```bash
# Example: Check status
../../scripts/roles/orchestrator/status-check.sh
```

---

## Related Documentation

- **[AGENTS.md](../../AGENTS.md)**
- **[Safety Guard Role](../safety-guard/README.md)**
- All other role documentation
