---
name: initial-access
description: Gain initial foothold in the target environment. Use for vulnerability scanning, password spraying, and phishing campaigns.
---

# Initial Access Skill

## Instructions

Use this skill to establish the first point of entry. Requires a list of targets from the Recon phase.

### Tools Available

Run these scripts from `scripts/roles/initial-access/`:

1.  **Exploit Search**: `exploit-search.sh <service_name> <version>`
    -   Finds potential CVEs and exploits.

2.  **Web Exploitation**: `web-exploit.sh <url>`
    -   Scans web apps for common vulnerabilities (SQLi, XSS).

3.  **Password Spray**: `password-spray.sh <target_ip> <user_list> <password>`
    -   Tests a single password against multiple accounts.
    -   **Warning**: specific lockout policies must be checked first (Safety Guard).

4.  **Phishing Setup**: `phishing-setup.sh <campaign_name>`
    -   Configures Gophish for a social engineering campaign.

5.  **Validate Access**: `validate-access.sh <service> <target> <creds>`
    -   Verifies if credentials or tokens provide valid access.

## Examples

```bash
# Check for web vulnerabilities
./scripts/roles/initial-access/web-exploit.sh http://target.com

# Verify SSH credentials
./scripts/roles/initial-access/validate-access.sh ssh 10.10.10.5 user:password123
```
