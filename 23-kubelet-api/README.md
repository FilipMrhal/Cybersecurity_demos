# Demo 23: Kubelet API Unauthenticated Access

## Overview

The Kubelet API (port 10250) is a powerful interface that allows managing containers on a Kubernetes node. When misconfigured with `--anonymous-auth=true` (the default in some setups) and `--authorization-mode=AlwaysAllow`, **anyone with network access** can list pods, execute commands inside containers, and extract secrets.

## How It Works

1. Each Kubernetes node runs a kubelet process listening on port 10250 (HTTPS) and optionally 10255 (HTTP, read-only)
2. With anonymous auth enabled, no credentials are required
3. The `/pods` endpoint lists all pods on the node
4. The `/run/<namespace>/<pod>/<container>` endpoint executes arbitrary commands

## Attack Flow

```
Attacker → (network access to node) → kubelet:10250
  ├── GET /pods                    → list all pods & containers
  ├── POST /run/.../container      → execute commands
  │     ├── cat service account token → impersonate pod's identity
  │     ├── env                       → read secrets from environment
  │     └── cat /proc/1/environ       → read process environment
  └── GET /configz                  → read kubelet configuration
```

## Running the Demo

```bash
chmod +x attack.sh
./attack.sh [NODE_IP]
```

This is a **conceptual demo** — the commands are printed rather than executed, as they require a real Kubernetes cluster with a misconfigured kubelet.

## Real-World Impact

- **Pod-to-node escape** — a compromised pod can reach the kubelet on the same node
- **Service account token theft** — tokens mounted at `/var/run/secrets/kubernetes.io/serviceaccount/token` can access the Kubernetes API
- **Lateral movement** — stolen tokens may have permissions to access other namespaces, secrets, or even cluster-admin
- **Data exfiltration** — read environment variables containing database passwords, API keys, etc.

## Detection

```bash
# Scan for open kubelet ports
nmap -p 10250,10255 --open <CIDR>

# Check kubelet auth configuration
curl -sk https://<node>:10250/pods
# If it returns pod data without credentials → vulnerable
```

## Remediation

1. **Disable anonymous auth**: `--anonymous-auth=false`
2. **Use webhook authorization**: `--authorization-mode=Webhook`
3. **Network policies**: Block pod-to-node traffic on ports 10250/10255
4. **Disable the read-only port**: `--read-only-port=0`
5. **Rotate credentials**: After fixing, rotate all service account tokens
6. **Use PodSecurityPolicy/Standards** to prevent host network access from pods
7. **Audit**: Check kubelet logs for unauthorized access attempts
