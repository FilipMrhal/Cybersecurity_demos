# Demo 21: ReDoS — Regular Expression Denial of Service

## Objective
Send a crafted string to an ASP.NET Core API with a vulnerable regex, showing measurable processing time increase. Compare with a fixed endpoint using timeout and input validation.

## Prerequisites
- .NET 9 SDK

## Run
```bash
dotnet run
```

## Attack
```bash
# Normal request — instant
curl "http://localhost:5000/vulnerable?email=user@example.com"

# Malicious request — slow (exponential backtracking)
curl "http://localhost:5000/vulnerable?email=aaaaaaaaaaaaaaaaaaaaaaaaa@evil.com"

# Fixed endpoint — handles it safely
curl "http://localhost:5000/fixed?email=aaaaaaaaaaaaaaaaaaaaaaaaa@evil.com"
```

## Expected
- Vulnerable endpoint: elapsed_ms grows exponentially with input length
- Fixed endpoint: responds instantly (input length limit + regex timeout)

## Remediation
- Limit input length before regex evaluation
- Use `RegexOptions.NonBacktracking` (.NET 7+) or set `matchTimeout`
- Use non-backtracking regex patterns
