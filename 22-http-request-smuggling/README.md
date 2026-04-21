# Demo 22: HTTP Request Smuggling (CL.TE)

## Objective
Demonstrate a Content-Length / Transfer-Encoding desync between Nginx (reverse proxy) and ASP.NET Core Kestrel (backend).

## Prerequisites
- .NET 9 SDK
- Docker + Docker Compose

## Run
```bash
# Terminal 1 — ASP.NET Core backend
dotnet run

# Terminal 2 — Nginx reverse proxy
docker compose up
```

## Attack
```bash
bash attack.sh
```

## Expected
Nginx uses Content-Length to size the body. The backend may process the smuggled portion differently. Watch the dotnet console output for split requests.

## Note
ASP.NET Core's Kestrel rejects ambiguous bodies by default since .NET 6, making it more resilient. This demo shows the vulnerability at the reverse proxy layer.

## Remediation
- Use HTTP/2 end-to-end
- Normalize headers at the reverse proxy
- Reject ambiguous requests
