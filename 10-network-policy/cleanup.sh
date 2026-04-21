#!/usr/bin/env bash
kubectl delete -f allow-api-to-db.yaml 2>/dev/null
kubectl delete -f default-deny.yaml 2>/dev/null
kubectl delete -f deployments.yaml 2>/dev/null
