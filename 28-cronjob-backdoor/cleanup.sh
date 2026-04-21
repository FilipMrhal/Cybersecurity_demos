#!/usr/bin/env bash
kubectl delete cronjob metrics-collector 2>/dev/null
kubectl delete job test-run 2>/dev/null
echo "Cleaned up."
