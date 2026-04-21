# Demo 29: Ingress Nginx Annotation Injection

## Overview

Demonstrates how a malicious Ingress annotation can inject Lua code into the nginx-ingress-controller configuration, achieving remote code execution (RCE) inside the controller pod. This is based on vulnerabilities like CVE-2021-25742.

## Attack Vector

The `nginx.ingress.kubernetes.io/configuration-snippet` annotation allows users to inject arbitrary nginx configuration. On vulnerable versions (< 1.9.5), this includes Lua code blocks that execute within the nginx worker process. Since the ingress controller often has access to cluster secrets and TLS certificates, this is a high-impact vulnerability.

## Prerequisites

```bash
minikube start
minikube addons enable ingress

# Wait for the ingress controller to be ready
kubectl -n ingress-nginx wait --for=condition=Available deploy/ingress-nginx-controller --timeout=120s
```

## Running the Demo

```bash
# Run the attack script
bash attack.sh

# Then manually trigger the Lua code:
curl -H 'Host: test.example.com' http://$(minikube ip)/

# Check the controller logs for the RCE output (the 'id' command result):
kubectl -n ingress-nginx logs deploy/ingress-nginx-controller | tail -10
```

## What This Proves

- Ingress annotations can inject arbitrary nginx configuration
- Lua code blocks execute as the nginx worker (often root)
- Any user with permission to create Ingress resources can exploit this
- The controller pod often has access to all TLS secrets in the cluster

## Remediation

1. **Upgrade ingress-nginx** to >= 1.9.5
2. **Disable `configuration-snippet`** annotation via controller flags:
   ```
   --annotations-risk-level=Critical
   ```
3. **Use RBAC** to restrict who can create/modify Ingress resources
4. **Use admission webhooks** to validate Ingress annotations
5. **Consider alternative** ingress controllers (Traefik, Envoy) with safer annotation models

## Cleanup

```bash
bash cleanup.sh
```
