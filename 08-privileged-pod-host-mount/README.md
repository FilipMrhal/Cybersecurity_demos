# Demo 8: Privileged Kubernetes Pod — Host Mount

## Prerequisites
```bash
minikube start
```

## Attack
```bash
bash attack.sh
```

## What Happens
1. A privileged pod mounts the host's entire filesystem at `/host`.
2. From inside the pod, the attacker reads `/host/etc/shadow` (password hashes) and `/host/etc/hostname`.
3. A secure pod is then deployed with hardened settings for comparison.

## Expected
- **Privileged pod**: Full host filesystem access, including sensitive files.
- **Secure pod**: Read-only root FS, non-root user, all capabilities dropped — cannot access host.

## Remediation
- Never use `privileged: true` in production.
- Never mount `hostPath: /` into containers.
- Enforce `runAsNonRoot`, `readOnlyRootFilesystem`, and `drop: ["ALL"]`.
- Use Pod Security Admission (PSA) or OPA Gatekeeper to prevent privileged pods cluster-wide.

## Cleanup
```bash
kubectl delete pod attacker secure-pod --grace-period=0 --force
```
