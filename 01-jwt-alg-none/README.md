# Demo 1: JWT alg:none Bypass

## Run
```bash
dotnet run
```

## Attack
```bash
bash attack.sh
```

## Expected
The API returns admin data despite the token having no valid signature.

## Remediation
Set `ValidateIssuerSigningKey = true` and pin `ValidAlgorithms = new[] { "RS256" }`.
