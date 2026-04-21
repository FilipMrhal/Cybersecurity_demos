# Demo 12: Kubernetes Secrets — Base64 Is Not Encryption

## Overview

Demonstrates that Kubernetes Secrets are only **base64-encoded**, not encrypted. Anyone with `kubectl get secret` permissions can trivially decode them.

## Threat

Developers often assume Kubernetes Secrets are secure. In reality, base64 is a reversible encoding — not encryption. Any user or compromised pod with read access to secrets can decode credentials instantly.

## Prerequisites

- Kubernetes cluster
- `kubectl` configured

## Steps

1. **Create the secret and decode it**:
   ```bash
   bash attack.sh
   ```

2. **Cleanup**:
   ```bash
   bash cleanup.sh
   ```

## Remediation

- Use **etcd encryption at rest** to encrypt secrets in the cluster store.
- Use external secret managers (HashiCorp Vault, AWS Secrets Manager, Azure Key Vault).
- Apply strict RBAC to limit who can read secrets.
- Consider tools like **Sealed Secrets** or **External Secrets Operator**.

## Key Takeaway

Base64 is encoding, not encryption. Never treat Kubernetes Secrets as a secure vault without additional encryption layers.
