# Demo 24: Exposed etcd — Full Cluster Compromise

## Overview

etcd is the key-value store that backs every Kubernetes cluster. It stores **all** cluster state: pod specs, ConfigMaps, Secrets, RBAC policies, and service account tokens. If etcd is exposed without authentication, an attacker has read/write access to the entire cluster — effectively gaining cluster-admin.

## How It Works

1. etcd listens on port 2379 (client) and 2380 (peer)
2. In misconfigured clusters, etcd may be accessible without mTLS
3. All Kubernetes secrets are stored in etcd under `/registry/secrets/`
4. By default, secrets are stored **base64-encoded but not encrypted**

## Attack Flow

```
Attacker → etcd:2379 (no auth)
  ├── endpoint health              → confirm access
  ├── get /registry/secrets --prefix → enumerate all secrets
  │     ├── database credentials
  │     ├── TLS certificates
  │     └── service account tokens
  ├── get /registry/secrets/kube-system/... → extract admin token
  └── kubectl --token=<stolen> ...  → full cluster access
```

## Running the Demo

```bash
chmod +x attack.sh
./attack.sh [ETCD_ENDPOINT]
```

This is a **conceptual demo** — the commands are printed rather than executed, as they require an actual exposed etcd instance.

## Real-World Impact

- **Full cluster compromise** — read and modify any resource
- **Secret extraction** — database passwords, API keys, TLS private keys
- **Persistent access** — create new ClusterRoleBindings for attacker-controlled service accounts
- **Supply chain attack** — modify pod specs to inject malicious containers
- **Data destruction** — delete all keys to wipe the cluster state

## Detection

```bash
# Scan for exposed etcd
nmap -p 2379,2380 --open <CIDR>

# Check if auth is required
ETCDCTL_API=3 etcdctl --endpoints=http://<target>:2379 endpoint health
# If "is healthy" without certs → vulnerable

# Check encryption at rest
kubectl get apiserver -o yaml | grep -A5 encryption
```

## Remediation

1. **Require mTLS** for all etcd client and peer connections
   ```
   --cert-file, --key-file, --trusted-ca-file
   --peer-cert-file, --peer-key-file, --peer-trusted-ca-file
   ```
2. **Enable encryption at rest** via `EncryptionConfiguration`:
   ```yaml
   apiVersion: apiserver.config.k8s.io/v1
   kind: EncryptionConfiguration
   resources:
     - resources: [secrets]
       providers:
         - aescbc:
             keys:
               - name: key1
                 secret: <base64-encoded-key>
         - identity: {}
   ```
3. **Network isolation** — etcd should only be reachable from API server nodes
4. **Firewall ports 2379/2380** from all non-control-plane traffic
5. **Enable etcd audit logging** to detect unauthorized access
6. **Rotate all secrets** after remediating an exposure
