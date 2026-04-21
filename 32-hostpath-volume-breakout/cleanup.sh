#!/usr/bin/env bash
kubectl delete pod host-writer --force --grace-period=0 2>/dev/null
echo "Pod deleted. Note: any files written to the host persist!"
