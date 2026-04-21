# Demo 15: Scanning Dependencies with npm audit and dotnet

## Overview

Demonstrates how to use built-in package manager tools to detect **known vulnerabilities** in project dependencies for both Node.js and .NET ecosystems.

## Threat

Applications often depend on hundreds of transitive packages. A single vulnerable dependency can introduce remote code execution, prototype pollution, or denial-of-service vulnerabilities into your application.

## Prerequisites

- Node.js and npm
- .NET SDK 9.0+

## Steps

1. **Run the scan**:
   ```bash
   bash scan.sh
   ```

2. Review the output:
   - `npm audit` will flag known CVEs in lodash, minimist, and node-fetch.
   - `dotnet list package --vulnerable` will flag issues in older System.Text.Json and Newtonsoft.Json versions.

## Remediation

- Run `npm audit fix` to auto-upgrade compatible versions.
- Update pinned versions in `package.json` / `.csproj` to patched releases.
- Integrate dependency scanning into CI/CD (GitHub Dependabot, Snyk, etc.).

## Key Takeaway

Dependency scanning should be automated and run on every build. Outdated libraries are one of the easiest attack vectors to exploit and easiest to fix.
