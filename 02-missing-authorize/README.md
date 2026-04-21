# Demo 2: Missing [Authorize] Attribute

## Run
```bash
dotnet run
```

## Attack
```bash
bash attack.sh
```

## Expected
- `/api/admin/users` returns 401 (protected).
- `/api/admin/config` returns 200 with secrets (vulnerable — missing `[Authorize]`).

## Remediation
Add `[Authorize]` to every admin endpoint, or use `app.MapGroup("/api/admin").RequireAuthorization()` to protect the entire group.
