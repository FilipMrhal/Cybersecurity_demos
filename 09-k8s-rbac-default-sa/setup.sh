#!/usr/bin/env bash
echo "=== K8s RBAC - Default Service Account Demo ==="
echo ""
echo "--- Setup: Create a secret ---"
kubectl create secret generic db-creds --from-literal=password=SuperSecret --dry-run=client -o yaml | kubectl apply -f -

echo ""
echo "--- Deploy recon pod with default SA ---"
kubectl apply -f recon-pod.yaml
kubectl wait --for=condition=Ready pod/recon --timeout=60s
