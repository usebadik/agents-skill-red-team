# Skill Template

Use this template when creating new skills for the Red Team Agent repository.

---

## Skill Metadata

```yaml
skill_name: [Descriptive name of the skill]
skill_id: [Unique identifier, e.g., SKILL-RECON-001]
version: 1.0
created_date: YYYY-MM-DD
last_updated: YYYY-MM-DD

# Role eligibility
role_eligibility:
  allowed_roles: []     # List of roles that can use this skill
  forbidden_roles: []   # Roles explicitly forbidden from using this
  requires_approval: boolean  # Does this need Orchestrator approval?

# MITRE ATT&CK Framework
mitre_attack:
  tactic: [Reconnaissance, Initial Access, Execution, etc.]
  technique_id: [T1XXX]
  technique_name: [Full technique name]
  sub_technique_id: [T1XXX.XXX]  # If applicable
  
# Technical requirements
requirements:
  privilege_level: [user, admin, system, root]
  operating_systems: [Windows, Linux, macOS, Any]
  tools_needed: []
  dependencies: []
  
# Operational characteristics
operational:
  detection_surface: [low, medium, high, very_high]
  noise_level: [silent, quiet, moderate, loud]
  reversible: boolean
  leaves_artifacts: boolean
  stability_risk: [minimal, low, medium, high]
  
# Safety and compliance
safety:
  legal_considerations: [List any legal concerns]
  ethical_concerns: [List ethical considerations]
  collateral_damage_risk: [none, low, medium, high]
  safety_guard_triggers: []  # Conditions that should trigger Safety Guard review
```

---

## Skill Description

### Purpose

[Describe what this skill accomplishes and when it should be used]

### Use Cases

- [Use case 1]
- [Use case 2]
- [Use case 3]

---

## Preconditions

Before executing this skill, ensure:

- [ ] [Precondition 1]
- [ ] [Precondition 2]
- [ ] [Precondition 3]
- [ ] Proper authorization obtained
- [ ] Role eligibility verified
- [ ] Orchestrator approval (if required)

---

## Inputs

```yaml
required_inputs:
  - input_name: string
    description: string
    type: [string, integer, boolean, array, object]
    required: boolean
    
optional_inputs:
  - input_name: string
    description: string
    default_value: any
```

---

## Implementation

### Method 1: [Primary Method]

**Description**: [Explain the approach]

**Steps**:
1. [Step 1]
2. [Step 2]
3. [Step 3]

**Example**:
```bash
# Example command or code
command --flags target
```

**Pros**:
- [Advantage 1]
- [Advantage 2]

**Cons**:
- [Limitation 1]
- [Limitation 2]

---

### Method 2: [Alternative Method]

**Description**: [Explain alternative approach]

**Steps**:
1. [Step 1]
2. [Step 2]

**When to use**: [Conditions where this method is preferable]

---

## Outputs

```yaml
success_outputs:
  - output_name: string
    description: string
    format: string
    
error_outputs:
  - error_code: string
    description: string
    recovery_action: string
```

---

## Detection Indicators

### Logs Generated

- [Log type 1]: [What to expect]
- [Log type 2]: [What to expect]

### Network Signatures

- [Signature 1]
- [Signature 2]

### Host Artifacts

- Files created: [List]
- Registry keys: [List]
- Processes spawned: [List]
- Memory modifications: [List]

### Detection Tools

Tools/systems likely to detect this skill:
- [Detection tool 1]: [What it will see]
- [Detection tool 2]: [What it will see]

---

## Evasion Techniques

### Stealth Improvements

- [Technique 1 to reduce detection]
- [Technique 2 to reduce noise]
- [Technique 3 for evasion]

### Living-Off-the-Land Alternatives

- [LOLBAS/GTFOBins alternative 1]
- [LOLBAS/GTFOBins alternative 2]

---

## Failure Modes & Rollback

### Common Failure Scenarios

**Scenario 1**: [Failure description]
- **Cause**: [Why it fails]
- **Symptom**: [How you'll know]
- **Recovery**: [How to fix]

**Scenario 2**: [Failure description]
- **Cause**: [Why it fails]
- **Symptom**: [How you'll know]
- **Recovery**: [How to fix]

### Rollback Procedure

If skill execution must be aborted:

1. [Rollback step 1]
2. [Rollback step 2]
3. [Verify clean state]

---

## Safety Considerations

### Legal

> ⚠️ **WARNING**: [Specific legal considerations]

### Ethical

> ⚠️ **CAUTION**: [Ethical concerns to be aware of]

### Operational

- **System Stability**: [Impact on target system]
- **Data Integrity**: [Risk to data]
- **Reversibility**: [Can this be undone?]

---

## Examples

### Example 1: [Scenario Name]

**Context**: [Describe the situation]

**Execution**:
```bash
# Commands or code
```

**Expected Output**:
```
[Sample output]
```

**Next Steps**: [What to do with the results]

---

### Example 2: [Another Scenario]

**Context**: [Describe the situation]

**Execution**:
```bash
# Commands or code
```

---

## Integration with Other Skills

### Prerequisite Skills

This skill typically follows:
- [Skill 1]: [Why]
- [Skill 2]: [Why]

### Follow-up Skills

After this skill, commonly use:
- [Skill 1]: [Why]
- [Skill 2]: [Why]

---

## References

### Tools & Resources

- [Tool name](url): [Description]
- [Resource name](url): [Description]

### Documentation

- [Official docs](url)
- [Research paper](url)
- [Blog post](url)

### Related MITRE ATT&CK Techniques

- [T1XXX](url): [Technique name]
- [T1YYY](url): [Technique name]

---

## Change Log

| Version | Date | Changes | Author |
|---------|------|---------|--------|
| 1.0 | YYYY-MM-DD | Initial creation | [Name] |

---

## Approval & Review

- **Created by**: [Name/Role]
- **Reviewed by**: [Name/Role]
- **Approved by**: Orchestrator on [Date]
- **Safety Guard Review**: [Pass/Fail/Conditional]

---

## Notes

[Any additional notes, caveats, or special considerations]
