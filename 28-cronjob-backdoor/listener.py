#!/usr/bin/env python3
from http.server import HTTPServer, BaseHTTPRequestHandler
import sys

class Handler(BaseHTTPRequestHandler):
    def do_POST(self):
        length = int(self.headers.get('Content-Length', 0))
        body = self.rfile.read(length).decode()
        print(f"\n[!] Received token:\n{body[:80]}...")
        self.send_response(200)
        self.end_headers()
        self.wfile.write(b"OK")

    def do_GET(self):
        self.send_response(200)
        self.end_headers()
        self.wfile.write(b"Listener active")

port = int(sys.argv[1]) if len(sys.argv) > 1 else 9999
print(f"[*] Listening on port {port}...")
HTTPServer(('0.0.0.0', port), Handler).serve_forever()
