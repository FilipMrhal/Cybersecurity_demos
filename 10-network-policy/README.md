# Demo 10: Network Policy — Blocking Lateral Movement

## Overview

Shows how Kubernetes **NetworkPolicy** resources can prevent lateral movement between pods. Without network policies, any pod can communicate with any other pod in the cluster.

## Threat

An attacker who compromises a frontend pod can pivot directly to the database, bypassing the API layer entirely. This is lateral movement within the cluster.

## Prerequisites

- Kubernetes cluster with a CNI that supports NetworkPolicy (e.g., Calico)
- For **minikube**: `minikube start --cni=calico`
- `kubectl` configured

> **Important:** minikube's default CNI does not enforce NetworkPolicy. You must start minikube with `--cni=calico` for this demo to work.

## Steps

1. **Run the full demo** (deploys, tests, applies policies, tests again):
   ```bash
   bash attack.sh
   ```

2. **Cleanup**:
   ```bash
   bash cleanup.sh
   ```

## Key Takeaway

Always apply a default-deny NetworkPolicy and explicitly whitelist only the traffic flows your application requires. This limits blast radius when a pod is compromised.
