---
name: lateral-movement
description: Propagate access across the network to reach target systems/objectives using pivoting, tunneling, and credential reuse.
---

# Lateral Movement Skill

## Instructions

Use this skill to move from a compromised host to other systems in the network.

### Tools Available

Run these scripts from `scripts/roles/lateral-movement/`:

1.  **Pivot Setup**: `pivot-setup.sh <tool> <user@gateway> <subnet>`
    -   Configures proxychains or sshuttle for pivoting.
    -   Example: `pivot-setup.sh sshuttle user@10.10.10.5 192.168.1.0/24`

2.  **Pass-the-Hash**: `pth-attack.sh <target_ip> <user> <hash>`
    -   Authenticates using NTLM hashes.

3.  **SSH Tunneling**: `ssh-tunnel.sh <local_port> <remote_host> <remote_port> <jump_host>`
    -   Creates encrypted tunnels for forwarding traffic.

4.  **Validate Route**: `validate-route.sh <target_ip>`
    -   Checks connectivity to a target through established pivots.

5.  **Spread Map**: `spread-map.sh`
    -   Tracks compromised hosts and network propagation.

## Examples

```bash
# Setup pivoting
./scripts/roles/lateral-movement/pivot-setup.sh sshuttle kali@10.10.10.5 192.168.20.0/24

# Execute Pass-the-Hash
./scripts/roles/lateral-movement/pth-attack.sh 192.168.20.10 Administrator aad3b435b51404eeaad3b435b51404ee:31d6cfe0d16ae931b73c59d7e0c089c0
```
