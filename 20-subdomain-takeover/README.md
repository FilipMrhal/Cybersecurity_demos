# Demo 20: Subdomain Takeover

## Overview

A subdomain takeover occurs when a DNS record (usually a CNAME) points to an external service that has been deprovisioned. An attacker can register that service and serve arbitrary content under your domain, inheriting its trust, cookies, and CSP exceptions.

## How It Works

1. `blog.example.com` has a CNAME pointing to `mycompany.azurewebsites.net`
2. The Azure app is deleted, but the DNS record remains ("dangling CNAME")
3. An attacker creates a new Azure Web App named `mycompany` and claims the hostname
4. `blog.example.com` now serves attacker-controlled content under **your** domain

## Vulnerable Services

Common services susceptible to subdomain takeover:

| Service | Fingerprint |
|---------|------------|
| Azure Web Apps | `*.azurewebsites.net` |
| AWS S3 | `*.s3.amazonaws.com` (NoSuchBucket) |
| GitHub Pages | `*.github.io` (404) |
| Heroku | `*.herokuapp.com` (No such app) |
| Shopify | `*.myshopify.com` |
| Fastly | `*.fastly.net` |

## Detection

### Manual Check

```bash
# Check for CNAME
dig blog.example.com CNAME +short

# Verify the target doesn't resolve
dig mycompany.azurewebsites.net A +short

# Check HTTP response
curl -sI https://blog.example.com
```

### Automated Scanning

```bash
# Enumerate subdomains first
subfinder -d example.com -o subdomains.txt

# Check for takeover
subjack -w subdomains.txt -t 100 -timeout 30 -ssl -v

# Alternative: nuclei with takeover templates
nuclei -l subdomains.txt -t takeovers/
```

## Impact

- **Phishing** — serve a login page under the trusted domain
- **Cookie theft** — if parent domain cookies are scoped to `*.example.com`
- **CSP bypass** — if the subdomain is allowlisted in Content-Security-Policy
- **OAuth token theft** — if the subdomain is a registered redirect URI
- **SEO poisoning** — inject malicious content indexed under the victim domain

## Remediation

1. **Remove DNS records** when decommissioning any external service
2. **Audit regularly** — run subdomain enumeration and takeover checks in CI/CD
3. **Use TXT verification** where the service supports it (proves domain ownership)
4. **Monitor certificate transparency logs** for unexpected certificates on your subdomains
5. **Implement a DNS change process** that requires deprovisioning records alongside services
