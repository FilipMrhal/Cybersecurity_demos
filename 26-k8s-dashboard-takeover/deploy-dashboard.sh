#!/usr/bin/env bash
echo "=== Kubernetes Dashboard Takeover Demo ==="
echo ""
echo "--- Step 1: Deploy Kubernetes Dashboard ---"
kubectl apply -f https://raw.githubusercontent.com/kubernetes/dashboard/v2.7.0/aio/deploy/recommended.yaml

echo ""
echo "--- Step 2: Patch to enable skip-login (VULNERABLE) ---"
kubectl -n kubernetes-dashboard patch deployment kubernetes-dashboard \
  --type='json' \
  -p='[{"op":"add","path":"/spec/template/spec/containers/0/args/-","value":"--enable-skip-login"}]'

echo ""
echo "--- Step 3: Create admin service account for dashboard ---"
kubectl apply -f dashboard-admin.yaml

echo ""
echo "--- Step 4: Start proxy ---"
echo "kubectl proxy --address=0.0.0.0 --accept-hosts='.*'"
echo ""
echo "Open: http://localhost:8001/api/v1/namespaces/kubernetes-dashboard/services/https:kubernetes-dashboard:/proxy/"
echo "Click 'Skip' to enter without credentials"
