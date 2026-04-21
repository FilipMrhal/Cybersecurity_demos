# Demo 9: Kubernetes RBAC — Default Service Account

## Overview

Demonstrates the risk of using the **default service account** in Kubernetes pods. The default SA often has overly broad permissions, allowing pods to read secrets and other sensitive resources.

## Threat

An attacker who compromises a pod running with the default service account can enumerate and read Kubernetes secrets, potentially extracting database credentials, API keys, and other sensitive data.

## Prerequisites

- Kubernetes cluster (minikube, kind, etc.)
- `kubectl` configured

## Steps

1. **Setup** — create a secret and deploy a recon pod with the default SA:
   ```bash
   bash setup.sh
   ```

2. **Attack** — read secrets from the default SA pod, then deploy a restricted SA and show it fails:
   ```bash
   bash attack.sh
   ```

3. **Cleanup**:
   ```bash
   bash cleanup.sh
   ```

## Key Takeaway

Always create dedicated service accounts with minimal RBAC permissions. Never rely on the default service account for production workloads.
