#!/usr/bin/env bash
kubectl delete pod spy --force --grace-period=0 2>/dev/null
echo "Cleaned up."
