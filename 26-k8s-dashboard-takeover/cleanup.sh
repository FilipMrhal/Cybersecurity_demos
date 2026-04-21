#!/usr/bin/env bash
kubectl delete pod cryptominer 2>/dev/null
kubectl delete -f dashboard-admin.yaml 2>/dev/null
kubectl delete -f https://raw.githubusercontent.com/kubernetes/dashboard/v2.7.0/aio/deploy/recommended.yaml 2>/dev/null
echo "Cleaned up."
