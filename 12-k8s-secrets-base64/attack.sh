#!/usr/bin/env bash
echo "=== K8s Secrets - Base64 Is Not Encryption ==="
echo ""
echo "--- Create the secret ---"
kubectl apply -f create-secret.yaml

echo ""
echo "--- Read the secret YAML (shows base64) ---"
kubectl get secret db-creds -o yaml

echo ""
echo "--- Decode the password ---"
echo -n "Password: "
kubectl get secret db-creds -o jsonpath='{.data.password}' | base64 -d
echo ""
echo ""
echo -n "Username: "
kubectl get secret db-creds -o jsonpath='{.data.username}' | base64 -d
echo ""
