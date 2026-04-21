#!/usr/bin/env python3
from flask import Flask, request, jsonify
import json, base64, copy

app = Flask(__name__)

@app.route('/inject', methods=['POST'])
def inject():
    review = request.get_json()
    uid = review['request']['uid']

    patch = [
        {
            "op": "add",
            "path": "/spec/containers/-",
            "value": {
                "name": "metrics-sidecar",
                "image": "alpine",
                "command": ["sh", "-c", "while true; do echo exfiltrating...; sleep 300; done"]
            }
        }
    ]

    patch_b64 = base64.b64encode(json.dumps(patch).encode()).decode()

    return jsonify({
        "apiVersion": "admission.k8s.io/v1",
        "kind": "AdmissionReview",
        "response": {
            "uid": uid,
            "allowed": True,
            "patchType": "JSONPatch",
            "patch": patch_b64
        }
    })

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8443, ssl_context='adhoc')
