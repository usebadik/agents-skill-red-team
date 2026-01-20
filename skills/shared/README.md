# Shared Skills

This directory contains **utility skills** that can be used across multiple roles. These are general-purpose capabilities that don't require specialized role authority.

---

## Overview

Shared skills are **role-agnostic** utilities that provide common functionality needed by multiple operational roles. They typically have low authority requirements and minimal risk.

---

## Skill Categories

### 1. Data Processing
- Data compression
- Encryption/decryption
- Encoding (base64, hex, etc.)
- Hash calculation
- Data parsing

### 2. Network Utilities
- Port checking
- Basic connectivity tests
- DNS lookups
- URL parsing
- Protocol handlers

### 3. File Operations
- File reading/writing
- Directory traversal
- File searching
- Metadata extraction
- Archive handling

### 4. System Information
- Time/date utilities
- Environment variable access
- Process listing
- Basic OS detection
- Path manipulation

### 5. Logging & Reporting
- Structured logging
- Report generation
- Data formatting
- Output sanitization
- Audit trail creation

---

## Usage Guidelines

### Role Eligibility

✅ **All roles** can use shared skills EXCEPT:
- **Orchestrator**: Delegates technical work
- **Safety Guard**: Uses specialized monitoring skills

### When to Create a Shared Skill

Create a skill here if:
- Used by 3+ different roles
- No special authority required
- Low operational risk
- General-purpose utility
- Doesn't require approval

### When NOT to Use Shared Skills

Don't use shared skills if you can:
- Redirect to role-specific skill instead
- Use built-in system utilities
- Accomplish with simple native commands

---

## Skill Template

All skills must follow the [SKILL_TEMPLATE.md](../SKILL_TEMPLATE.md) format.

---

## Available Skills

```
skills/shared/
├── data-compression/
├── encryption/
├── encoding/
├── network-utils/
├── file-ops/
├── logging/
└── reporting/
```

(Note: Specific skill implementations can be added as the repository grows)

---

## Example: Data Compression Skill

**Skill Name**: Data Compression  
**Skill ID**: SKILL-SHARED-001  
**Role Eligibility**: All operational roles  
**MITRE ATT&CK**: T1560 - Archive Collected Data

**Purpose**: Compress files/data for efficient storage or transfer

**Detection Surface**: Low  
**Noise Level**: Silent

---

## Contributing Shared Skills

When contributing a shared skill:

1. Use the skill template
2. Ensure it's truly cross-role
3. Document role eligibility clearly
4. Include MITRE ATT&CK mapping
5. Add detection indicators
6. Provide usage examples

---

## Related Documentation

- **[../SKILL_TEMPLATE.md](../SKILL_TEMPLATE.md)** - Skill structure
- **[../role-specific/](../role-specific/)** - Role-bound skills
- **[../../AGENTS.md](../../AGENTS.md)** - Role definitions
