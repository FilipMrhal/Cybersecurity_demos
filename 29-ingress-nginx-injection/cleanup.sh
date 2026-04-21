#!/usr/bin/env bash
kubectl delete -f evil-ingress.yaml 2>/dev/null
kubectl delete -f demo-service.yaml 2>/dev/null
echo "Cleaned up."
