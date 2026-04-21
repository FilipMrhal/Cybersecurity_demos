# Demo 7: Content Security Policy Enforcement

## Objective
Show that a strict CSP blocks inline script injection, and removing the CSP allows it to execute.

## Prerequisites
- .NET 9 SDK

## Run
```bash
dotnet run
```

## Demo Steps
1. Open http://localhost:5000/without-csp — scripts execute normally
2. Open http://localhost:5000/with-csp — scripts are blocked by CSP
3. Open DevTools Console to see CSP violation errors
4. Try the "Inject Script" button on both pages

## Remediation
Always deploy a strict CSP. Use nonce-based policies for SPAs. Report violations with `report-uri` or `report-to`.
