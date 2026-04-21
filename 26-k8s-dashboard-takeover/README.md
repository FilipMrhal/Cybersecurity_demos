# Demo 26: Kubernetes Dashboard Takeover

## Overview

Demonstrates how an exposed Kubernetes Dashboard with skip-login enabled gives an attacker full cluster admin access, allowing them to deploy arbitrary workloads like cryptominers.

## Attack Vector

The Kubernetes Dashboard is a web-based management UI. When deployed with `--enable-skip-login` and bound to an admin service account, anyone who can reach the dashboard URL can skip authentication and operate with cluster-admin privileges.

## Prerequisites

```bash
minikube start
```

## Running the Demo

```bash
# Deploy the vulnerable dashboard
bash deploy-dashboard.sh

# Start the kubectl proxy (in a separate terminal)
kubectl proxy --address=0.0.0.0 --accept-hosts='.*'

# Open the dashboard in a browser:
# http://localhost:8001/api/v1/namespaces/kubernetes-dashboard/services/https:kubernetes-dashboard:/proxy/

# Click "Skip" on the login page to enter without credentials

# From the dashboard, an attacker could deploy the cryptominer:
kubectl apply -f cryptominer-pod.yaml

# Verify the miner is running
kubectl get pod cryptominer
kubectl logs cryptominer
```

## What This Proves

- An exposed dashboard with skip-login allows unauthenticated cluster access
- The dashboard-admin ServiceAccount grants full cluster-admin privileges
- Attackers can deploy cryptominers, exfiltrate secrets, or pivot further
- This mirrors real-world incidents (e.g., Tesla's exposed dashboard in 2018)

## Remediation

1. **Never enable `--enable-skip-login`** in production
2. **Require token-based authentication** for the dashboard
3. **Use NetworkPolicies** to restrict access to the dashboard namespace
4. **Use RBAC** to limit the dashboard's service account to read-only
5. **Consider alternatives** like Lens or k9s that don't expose a web UI

## Cleanup

```bash
bash cleanup.sh
```
