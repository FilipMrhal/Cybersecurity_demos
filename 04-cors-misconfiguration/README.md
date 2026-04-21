# Demo 4: CORS Misconfiguration

## Run
```bash
# Terminal 1 — start the API
dotnet run

# Terminal 2 — serve the evil page
python3 -m http.server 8080
```

## Attack
Open `http://localhost:8080/evil.html` in a browser and click **Steal Order Data**.

Or run the automated check:
```bash
bash attack.sh
```

## Expected
The evil page successfully fetches order data from `localhost:5000` because the API returns `Access-Control-Allow-Origin: *`.

## Remediation
Restrict allowed origins to your own domains:
```csharp
policy.WithOrigins("https://myapp.example.com")
      .AllowAnyHeader()
      .AllowAnyMethod();
```
