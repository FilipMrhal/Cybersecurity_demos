# Demo 28: CronJob Backdoor Persistence

## Overview

Demonstrates how an attacker with cluster access can create a Kubernetes CronJob that periodically exfiltrates service account tokens to an external listener, establishing persistent access even after the initial compromise is remediated.

## Attack Vector

Kubernetes CronJobs run on a schedule and are often overlooked during incident response. An attacker names the CronJob something innocuous (`metrics-collector`) and sets history limits to 0, making completed jobs disappear. The job reads the pod's service account token and POSTs it to an attacker-controlled server.

## Prerequisites

```bash
minikube start
```

## Running the Demo

```bash
# Terminal 1: Start the attacker listener
python3 listener.py 9999

# Terminal 2: Deploy the backdoor
bash attack.sh

# Trigger the job manually instead of waiting 10 minutes
kubectl create job --from=cronjob/metrics-collector test-run

# Watch the listener for incoming tokens
```

## What This Proves

- CronJobs provide persistence that survives pod deletion
- Setting history limits to 0 hides evidence of past executions
- Innocuous names (`metrics-collector`) blend in with legitimate workloads
- Exfiltrated service account tokens allow API access from outside the cluster

## Detection

```bash
# List all CronJobs sorted by creation time (new ones are suspicious)
kubectl get cronjobs -A --sort-by=.metadata.creationTimestamp

# Inspect CronJob commands for suspicious activity
kubectl get cronjobs -A -o jsonpath='{range .items[*]}{.metadata.name}: {.spec.jobTemplate.spec.template.spec.containers[0].command}{"\n"}{end}'

# Check for jobs with history limits set to 0
kubectl get cronjobs -A -o json | jq '.items[] | select(.spec.successfulJobsHistoryLimit == 0) | .metadata.name'
```

## Remediation

1. **Audit CronJobs regularly** across all namespaces
2. **Use RBAC** to restrict who can create CronJobs
3. **Use OPA/Gatekeeper** to require labels and annotations on CronJobs
4. **Monitor egress traffic** for unexpected outbound connections
5. **Alert on new CronJob creation** via audit logs

## Cleanup

```bash
bash cleanup.sh
```
