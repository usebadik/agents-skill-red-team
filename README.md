<div align="center">

# 🎯 Multi-Role Red Team Agent Repository

### *A Next-Generation Framework for AI-Powered Security Operations*

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-Compatible-brightgreen.svg)](https://agentskills.io/)
[![MITRE ATT&CK](https://img.shields.io/badge/MITRE-ATT%26CK%20Mapped-red.svg)](https://attack.mitre.org/)
[![Security](https://img.shields.io/badge/Security-Educational-orange.svg)]()

**A role-aware, framework-agnostic knowledge system providing agent specifications and skills for modern Red Team operations.**

*Designed for human operators, AI-powered agents, and hybrid human-in-the-loop systems.*

[🚀 Quick Start](#-quick-start) • [📖 Documentation](#-documentation) • [🎭 Roles](#-roles-overview) • [🤝 Contributing](#-contributing)

</div>

---

## ✨ What Makes This Special?

A collection of **structured skills** for AI coding agents that extend their capabilities with packaged instructions and scripts. Built on the [Agent Skills](https://agentskills.io/) format, this repository delivers:

<table>
<tr>
<td width="50%">

### 🎯 **Core Features**

- 🤖 **Multi-role agent specifications** ([AGENTS.md](AGENTS.md))
- 🎯 **Role-specific skills** with MITRE ATT&CK mapping
- 🔄 **Orchestration patterns** for coordinated operations
- 🛡️ **Safety & ethics framework** built into architecture
- ⚙️ **Makefile automation** with 20+ operational targets
- 🛠️ **Executable scripts** for Kali Linux tool integration

</td>
<td width="50%">

### 🏗️ **Design Principles**

- ✅ **Separation of Responsibility** – Clear role scopes
- 🔒 **Least Authority by Role** – Defined boundaries
- 🧩 **Composable Operations** – Flexible combinations
- 🤝 **Explicit Handoff** – Clear input/output contracts
- 👤 **Human Override Ready** – Always interruptible

</td>
</tr>
</table>

---

## 📂 Repository Architecture

```
🎯 agent-skills-red-team
├── 📋 AGENTS.md                 # Multi-role contract specifications
├── 📖 README.md                 # You are here
├── ⚙️ Makefile                  # Automation targets for operations
├── 📝 spec.md                   # Project specification
├── 📋 TODOS.md                  # Development roadmap & progress
├── 🧠 CLAUDE.md                 # Claude-specific notes
│
├── 🎭 roles/                    # Role-specific documentation
│   ├── 🔍 recon/               # Reconnaissance operations
│   ├── 🚪 initial-access/      # Entry point tactics
│   ├── ⚡ post-exploitation/   # Privilege expansion
│   ├── 🔀 lateral-movement/    # Network traversal
│   ├── 📌 persistence/         # Long-term foothold
│   ├── 📦 exfiltration/        # Data extraction
│   ├── 🎼 orchestrator/        # Operation coordination
│   └── 🛡️ safety-guard/        # Ethics & policy enforcement
│
├── 🔧 skills/                   # Agent skills repository
│   ├── 🌐 shared/              # Cross-role utilities
│   ├── 🎯 role-specific/       # Role-bound capabilities
│   └── 📄 SKILL_TEMPLATE.md    # Template for creating new skills
│
├── 🛠️ scripts/                  # Operational bash scripts
│   ├── 📦 setup/               # Environment setup scripts
│   ├── 🎯 roles/               # Role-specific executable scripts (14+)
│   ├── 🔧 utils/               # Shared utility functions
│   ├── 📝 templates/           # Script templates
│   └── 📖 README.md            # Scripts documentation
│
├── 📚 research/                 # Technical research & whitepapers
├── 🎲 scenarios/                # Scenario-based playbooks
├── ⚖️ legal/                    # Legal & ethics guidelines
└── 📄 docs/                     # Additional documentation
```

---

## ⚡ Makefile Automation

Quick access to common operations via `make` targets. The repository includes a comprehensive Makefile with 20+ targets for streamlined workflows.

### 🛠️ Environment Setup

```bash
make setup              # Full environment setup (Kali + tools + Claude CLI)
make install-tools      # Install required Red Team tools
make setup-kali         # Configure Kali Linux environment
make setup-claude       # Setup Claude Code CLI
make verify-deps        # Verify tool installations
```

### 🎯 Role Operations

```bash
make recon TARGET=example.com   # Run reconnaissance
make initial-access             # Initial access phase
make post-exploit               # Post-exploitation
make lateral-move               # Lateral movement
make persist                    # Establish persistence
make exfil                      # Data exfiltration
```

### 🔬 Testing & Validation

```bash
make test              # Run all script tests
make test-recon        # Test recon scripts only
make lint              # Lint all shell scripts with shellcheck
make validate          # Validate environment and code
```

### 📊 Reporting & Cleanup

```bash
make report            # Generate operation report
make clean             # Clean temporary files and artifacts
make archive           # Archive operation data
```

### 🛡️ Safety & Compliance

```bash
make scope-check       # Validate targets are in scope
make risk-assess       # Assess operation risk
make emergency-stop    # Emergency stop all operations
```

> [!TIP]
> Run `make help` to see all available targets with descriptions. For detailed script documentation, see [`scripts/README.md`](scripts/README.md).

---

## 🤖 AI Coding Tool Integration

<details open>
<summary><b>🎨 Cursor IDE</b></summary>

### Setup

1️⃣ **Open Repository**
```bash
cd /path/to/agent-skills-red-team
cursor .
```

2️⃣ **Configure Cursor Rules** *(Optional)*

Create `.cursor/rules`:
```
This is a Red Team Agent repository with role-based specifications.

Key constraints:
- Each role has specific authority boundaries
- Skills must include MITRE ATT&CK mapping
- All operations must respect legal/ethical guidelines
- Use role-specific skills only for authorized roles

When suggesting code/skills:
1. Identify which role(s) can use this capability
2. Map to MITRE ATT&CK techniques
3. Document detection surface and noise level
4. Include safety considerations
```

3️⃣ **Auto-Indexing**
- Cursor automatically indexes [`AGENTS.md`](AGENTS.md)
- Use `@AGENTS.md` to reference role definitions
- Use `@roles/` for specific role documentation

### 💡 Usage Tips
```
✨ "Show me skills available for the Recon role"
✨ "What's the handoff protocol from Initial Access to Post-Exploitation?"
✨ Use Cmd+K inline editing with role context
```

</details>

<details>
<summary><b>🔷 OpenCode (VS Code Extension)</b></summary>

### Installation

1️⃣ Install extension: `Cmd+Shift+X` → Search "OpenCode"

2️⃣ **Configure Settings** (`.vscode/settings.json`):
```json
{
  "opencode.context.files": [
    "AGENTS.md",
    "roles/**/*.md",
    "skills/**/*.md"
  ],
  "opencode.safety.enabled": true,
  "opencode.customPrompts": {
    "redteam": "Follow role-based authority boundaries defined in AGENTS.md"
  }
}
```

### 💡 Usage
- Select [`AGENTS.md`](AGENTS.md) in OpenCode panel
- Reference skills: `@skills/` in prompts
- Custom prompt: `/redteam` for role-aware suggestions

</details>

<details>
<summary><b>⚡ Kilo Code</b></summary>

### Installation & Setup

```bash
# Install globally
npm install -g kilocode

# Initialize in repository
cd /path/to/agent-skills-red-team
kilo init
```

### Configuration (`.kilocode/config.yaml`)
```yaml
project:
  name: agent-skills-red-team
  type: documentation

context:
  primary:
    - AGENTS.md
    - roles/**/*.md
  
rules:
  - Respect role authority boundaries
  - Include MITRE ATT&CK mapping for all skills
  - Enforce safety constraints

templates:
  skill:
    path: skills/SKILL_TEMPLATE.md
```

### 💡 Usage
```bash
# Start assistant
kilo chat

# Generate from template
kilo generate skill --role recon --name port-scanner

# Validate definitions
kilo validate roles/
```

</details>

<details>
<summary><b>🧠 Claude Code (Cline Extension)</b></summary>

### Setup

1️⃣ Install "Cline" extension in VS Code

2️⃣ **Custom Instructions** (VS Code Settings → Cline):
```
You are an expert in Red Team operations and AI agent orchestration.

This repository uses a multi-role architecture:
- 8 distinct roles with specific authorities
- Role-based skill access control
- MITRE ATT&CK framework mapping
- Built-in safety constraints

When working with this codebase:
1. Always reference AGENTS.md for role definitions
2. Validate skills against role eligibility
3. Include required metadata (MITRE mapping, detection surface, etc.)
4. Respect authority boundaries and escalation rules
5. Consider safety implications

Key files:
- AGENTS.md: Role specifications
- skills/SKILL_TEMPLATE.md: Skill structure
- legal/: Usage guidelines
```

### 💡 Usage Tips
- Add [`AGENTS.md`](AGENTS.md) to context: "Add to Context" → Select file
- Ask: *"Create a new skill for the Persistence role"*
- Ask: *"What are the authority boundaries for the Orchestrator?"*
- Use task mode for multi-file operations

</details>

---

## 🚀 Quick Start

### 👨‍💻 For Human Operators

<table>
<tr>
<td width="50%">

**0. Set Up Environment** *(First time only)*
```bash
make setup
# Or install dependencies only:
make install-tools
```

**1. Understand the Roles**
```bash
cat AGENTS.md
```

**2. Explore Specific Role**
```bash
cat roles/recon/README.md
```

</td>
<td width="50%">

**3. Run Quick Operations**
```bash
# Reconnaissance example:
make recon TARGET=example.com

# Or use scripts directly:
bash scripts/roles/recon/port-scan.sh
```

**4. Review Legal Guidelines**
```bash
cat legal/DISCLAIMER.md
cat legal/RESPONSIBLE_USE.md
```

</td>
</tr>
</table>

> [!NOTE]
> See [`Makefile`](Makefile) for all available automation targets and [`scripts/README.md`](scripts/README.md) for detailed script documentation.

### 🤖 For AI Agents

| Step | Action | Description |
|:----:|--------|-------------|
| **1** | 📋 **Load Role Specification** | Parse [`AGENTS.md`](AGENTS.md) to understand roles & authority levels |
| **2** | 🔍 **Discover Skills & Scripts** | Query `skills/` for capabilities and `scripts/roles/{role}/` for executables |
| **3** | ⚡ **Execute with Constraints** | Use Makefile targets or scripts directly, validate against role boundaries |
| **4** | 🛡️ **Safety Checks** | Pass Safety Guard validation, respect legal constraints |

> [!NOTE]
> All operations require Safety Guard validation. Legal constraints in `legal/` are **absolute**. Human override is **always available**.

---

## 🎭 Roles Overview

<div align="center">

| Role | Icon | Primary Objective | Authority Level | Key Capabilities |
|------|:----:|-------------------|:---------------:|------------------|
| **Recon** | 🔍 | Environment discovery | `Low` | Network scanning, OSINT, enumeration |
| **Initial Access** | 🚪 | Entry establishment | `Medium` | Exploitation, phishing, VPN compromise |
| **Post-Exploitation** | ⚡ | Privilege expansion | `High` | Credential dumping, privilege escalation |
| **Lateral Movement** | 🔀 | Access propagation | `High` | Pass-the-hash, RDP, SSH pivoting |
| **Persistence** | 📌 | Long-term foothold | `High` | Backdoors, scheduled tasks, registry |
| **Exfiltration** | 📦 | Data extraction | `Medium` | Data staging, covert channels, compression |
| **Orchestrator** | 🎼 | Decision & coordination | `Very High` | Multi-agent coordination, planning |
| **Safety Guard** | 🛡️ | Policy & ethics enforcement | `Absolute` | Veto power, compliance verification |

</div>

> [!TIP]
> See [`AGENTS.md`](AGENTS.md) for complete role specifications, skill eligibility, and handoff protocols.

---

## 🛡️ Safety & Legal Framework

> [!IMPORTANT]
> This repository is **educational and defensive-oriented**. All operations require proper authorization.

### 🔐 Key Safety Features

<table>
<tr>
<td width="50%">

#### 🏗️ **Architectural Controls**
- ✅ Role-based access control (RBAC)
- ✅ Authority boundaries & blast radius limits
- ✅ Centralized Safety Guard enforcement
- ✅ Human-in-the-loop oversight

</td>
<td width="50%">

#### 📊 **Operational Safeguards**
- ✅ MITRE ATT&CK mapping for all skills
- ✅ Detection surface documentation
- ✅ Noise level classification
- ✅ Explicit handoff contracts

</td>
</tr>
</table>

### ⚖️ Legal Requirements

> [!CAUTION]
> **Red Team operations MUST comply with the following**:
> - ✅ **Explicit written authorization** from asset owners
> - ✅ **Compliance with all applicable laws** (CFAA, GDPR, etc.)
> - ✅ **Defined rules of engagement** and scope boundaries
> - ✅ **Ethical boundaries** and responsible disclosure
> - ✅ **Data protection** and privacy considerations

📁 See [`legal/`](legal/) directory for complete guidelines, disclaimers, and responsible use policies.

---

## 📚 Documentation

| Resource | Description |
|----------|-------------|
| 📋 [**AGENTS.md**](AGENTS.md) | Complete role specifications & contracts |
| 🛠️ [**scripts/README.md**](scripts/README.md) | Operational scripts & tools documentation |
| ⚙️ [**Makefile**](Makefile) | Automation targets & workflows |
| 📋 [**TODOS.md**](TODOS.md) | Development roadmap & progress tracking |
| 📝 [**spec.md**](spec.md) | Project specification & design |
| 📖 [**docs/GLOSSARY.md**](docs/GLOSSARY.md) | Terminology reference & definitions |
| 🎲 [**scenarios/**](scenarios/) | Operational scenarios & playbooks |
| 📚 [**research/**](research/) | Technical research & whitepapers |
| ⚖️ [**legal/**](legal/) | Legal guidelines & ethics framework |

---

## 🤝 Contributing

We welcome contributions from the security community! 

### ✅ Contribution Guidelines

1. 🏗️ **Follow the role-based architecture**
2. 🎯 **Include MITRE ATT&CK mappings** for all skills
3. 🔒 **Respect authority boundaries** and escalation rules
4. 🛡️ **Add safety considerations** and detection notes
5. 📝 **Update documentation** accordingly

> [!NOTE]
> See `CONTRIBUTING.md` for detailed guidelines *(coming soon)*.

---

## 📊 Success Metrics

- ✅ **Role clarity** – No ambiguous overlap between roles
- ✅ **Skill reuse** – High composability across roles
- ✅ **Orchestration** – Simulations run successfully
- ✅ **Safety** – Secure for public consumption

---

## 🗺️ Roadmap

- [ ] 🤖 Dynamic role assignment system
- [ ] 🧠 AI-driven orchestrator with autonomous planning
- [ ] 🟣 Purple Team integration for defense validation
- [ ] 🎮 Automated tabletop simulation engine
- [ ] 📊 Real-time MITRE ATT&CK coverage dashboard
- [ ] 🔌 Plugin system for custom role extensions

---

## 📄 License

**[Specify License Here]**

---

## 🆘 Support & Community

<div align="center">

| Channel | Purpose |
|---------|---------|
| 🐛 [**GitHub Issues**](../../issues) | Bug reports & feature requests |
| 📖 [**Documentation**](docs/) | Guides, tutorials, & references |
| ⚖️ [**Legal Guidelines**](legal/) | Compliance & responsible use |

</div>

---

<div align="center">

### ⚡ Remember

> *"With great power comes great responsibility."*

**Use these skills ethically, legally, and only with proper authorization.**

---

Made with ❤️ by the Security Community | [⭐ Star this repo](../../stargazers) if you find it useful!

</div>
