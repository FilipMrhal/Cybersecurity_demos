#!/usr/bin/env bash
echo "=== RBAC Attack Demo ==="
echo ""
echo "--- From default SA pod: reading secrets ---"
kubectl exec recon -- kubectl get secrets 2>&1
echo ""
kubectl exec recon -- sh -c "kubectl get secret db-creds -o jsonpath='{.data.password}' | base64 -d" 2>&1
echo ""
echo ""
echo "--- Deploy restricted SA ---"
kubectl apply -f restricted-sa.yaml
kubectl apply -f recon-safe-pod.yaml
kubectl wait --for=condition=Ready pod/recon-safe --timeout=60s
echo ""
echo "--- From restricted SA pod: trying to read secrets ---"
kubectl exec recon-safe -- kubectl get secrets 2>&1
echo "(Should be forbidden)"
