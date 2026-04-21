# Demo 3: Mass Assignment (Over-Posting)

## Run
```bash
dotnet run
```

## Attack
```bash
bash attack.sh
```

## Expected
- Bob is created with `Role = "User"` and `IsAdmin = false` (defaults).
- Mallory sends extra fields and gets `Role = "Admin"` and `IsAdmin = true` — privilege escalation.

## Remediation
Use a DTO (Data Transfer Object) that only exposes allowed fields:

```csharp
public record CreateUserDto(string Name, string Email);

app.MapPost("/api/users", (CreateUserDto dto) =>
{
    var user = new User { Name = dto.Name, Email = dto.Email };
    // Role and IsAdmin are never bound from input
});
```
