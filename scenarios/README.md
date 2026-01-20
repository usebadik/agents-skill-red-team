# Scenarios

Operational scenario playbooks and templates for multi-role Red Team operations.

---

## Overview

This directory contains **scenario-based playbooks** that demonstrate how multiple roles coordinate to achieve operational objectives. Each scenario shows the complete lifecycle from reconnaissance to reporting.

---

## Scenario Structure

Each scenario should include:

1. **Objective**: What is the goal?
2. **Scope**: What's in bounds?
3. **Roles Involved**: Which roles participate?
4. **Phase Breakdown**: Step-by-step execution
5. **Handoff Points**: Role transitions
6. **Success Criteria**: How to measure success
7. **Lessons Learned**: Post-operation insights

---

## Scenario Categories

### 1. External Network Penetration
- Objective: Gain access from external network position
- Roles: Recon → Initial Access → Post-Exploitation
- Typical Duration: 2-5 days

### 2. Internal Network Assessment
- Objective: Assess security from insider threat perspective
- Roles: Post-Exploitation → Lateral Movement → Exfiltration
- Typical Duration: 3-7 days

### 3. Adversary Emulation
- Objective: Simulate specific APT tactics
- Roles: All roles (coordinated campaign)
- Typical Duration: 1-4 weeks

### 4. Crown Jewels Compromise
- Objective: Reach specific high-value targets
- Roles: Recon → Initial Access → Lateral Movement → Persistence
- Typical Duration: 1-2 weeks

### 5. Data Exfiltration Simulation
- Objective: Test data loss prevention controls
- Roles: Initial Access → Post-Exploitation → Exfiltration
- Typical Duration: 2-4 days

---

## Example Scenario Template

```markdown
# Scenario: [Name]

## Objective
[Clear statement of goal]

## Scope
- In-scope: [List]
- Out-of-scope: [List]
- Time window: [Duration]

## Roles Involved
- Role 1: [Responsibility]
- Role 2: [Responsibility]

## Phase 1: [Phase Name]
**Role**: [Active role]  
**Objective**: [What to achieve]  
**Actions**:
1. [Action 1]
2. [Action 2]

**Outputs**: [What's produced]

## Phase 2: [Next Phase]
...

## Success Criteria
- [ ] [Criterion 1]
- [ ] [Criterion 2]

## Lessons Learned
[After scenario execution]
```

---

## Tabletop Exercises

Scenarios can be used for **tabletop simulations** where:
- No actual exploitation occurs
- Teams walk through theoretical execution
- Defensive teams respond with countermeasures
- Focus on strategic decision-making

---

## Purple Team Integration

Scenarios support **Purple Team exercises** by:
- Showing attacker perspective (Red)
- Revealing detection opportunities (Blue)
- Facilitating defender collaboration
- Improving overall security posture

---

## Contributing Scenarios

When adding scenarios:
1. Base on real-world operations (sanitized)
2. Include all role handoffs
3. Document decision points
4. Add Safety Guard interventions
5. Provide defensive recommendations

---

## Related Documentation

- **[../AGENTS.md](../AGENTS.md)** - Role specifications
- **[../roles/](../roles/)** - Individual role documentation

---

**Scenario Repository**: This directory will grow over time with community contributions.
