#!/usr/bin/env bash
echo "=== ReDoS Attack Demo (ASP.NET Core) ==="
echo ""
echo "--- Normal request (vulnerable endpoint) ---"
curl -s "http://localhost:5000/vulnerable?email=user@example.com" | jq .
echo ""
echo "--- Malicious request (vulnerable endpoint, 25 a's + non-matching suffix) ---"
echo "WARNING: This may hang the server thread for several seconds!"
time curl -s "http://localhost:5000/vulnerable?email=aaaaaaaaaaaaaaaaaaaaaaaaa@evil.com" | jq .
echo ""
echo "--- Same malicious input on fixed endpoint ---"
time curl -s "http://localhost:5000/fixed?email=aaaaaaaaaaaaaaaaaaaaaaaaa@evil.com" | jq .
echo "(Should respond instantly or timeout safely)"
