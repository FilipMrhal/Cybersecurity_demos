#!/usr/bin/env bash
echo "=== Network Policy — Blocking Lateral Movement ==="
echo ""

echo "--- Step 1: Deploy workloads ---"
kubectl apply -f deployments.yaml
echo "Waiting for pods..."
kubectl wait --for=condition=Ready pod -l app=postgres --timeout=90s
kubectl wait --for=condition=Ready pod -l app=frontend --timeout=90s
kubectl wait --for=condition=Ready pod -l app=order-api --timeout=90s
echo ""

FRONTEND=$(kubectl get pod -l app=frontend -o jsonpath='{.items[0].metadata.name}')
API=$(kubectl get pod -l app=order-api -o jsonpath='{.items[0].metadata.name}')

echo "--- Step 2: Without NetworkPolicy — everyone can reach postgres ---"
echo ""
echo "[frontend -> postgres]"
kubectl exec "$FRONTEND" -- nc -zv -w3 postgres 5432 2>&1
echo ""
echo "[order-api -> postgres]"
kubectl exec "$API" -- nc -zv -w3 postgres 5432 2>&1
echo ""

echo "--- Step 3: Apply default-deny policy ---"
kubectl apply -f default-deny.yaml
sleep 2
echo ""
echo "[frontend -> postgres] (should FAIL)"
kubectl exec "$FRONTEND" -- nc -zv -w3 postgres 5432 2>&1
echo ""
echo "[order-api -> postgres] (should FAIL)"
kubectl exec "$API" -- nc -zv -w3 postgres 5432 2>&1
echo ""

echo "--- Step 4: Allow only order-api -> postgres ---"
kubectl apply -f allow-api-to-db.yaml
sleep 2
echo ""
echo "[frontend -> postgres] (should still FAIL)"
kubectl exec "$FRONTEND" -- nc -zv -w3 postgres 5432 2>&1
echo ""
echo "[order-api -> postgres] (should SUCCEED)"
kubectl exec "$API" -- nc -zv -w3 postgres 5432 2>&1
