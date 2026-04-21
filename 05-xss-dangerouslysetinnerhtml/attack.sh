#!/usr/bin/env bash
echo "=== XSS via dangerouslySetInnerHTML ==="
echo ""
echo "--- Step 1: Serve the page ---"
echo "Run:  python3 -m http.server 8080"
echo "Open: http://localhost:8080/index.html"
echo ""
echo "--- Step 2: Observe ---"
echo "Mallory's pre-loaded comment triggers an alert() via <img onerror>."
echo "The 'Vulnerable' section executes the script; the 'Safe' section shows raw text."
echo ""
echo "--- Step 3: Try your own payload ---"
echo 'Type this in the input box and click Post:'
echo '  <img src=x onerror="alert(document.cookie)" />'
echo ""
echo "--- Starting server ---"
python3 -m http.server 8080
