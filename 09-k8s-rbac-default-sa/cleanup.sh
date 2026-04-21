#!/usr/bin/env bash
kubectl delete pod recon recon-safe --force --grace-period=0 2>/dev/null
kubectl delete -f restricted-sa.yaml 2>/dev/null
kubectl delete secret db-creds 2>/dev/null
