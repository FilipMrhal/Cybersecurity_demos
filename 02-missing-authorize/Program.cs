using Microsoft.AspNetCore.Authorization;

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddAuthorization();
var app = builder.Build();
app.UseAuthorization();

// PROTECTED endpoint
app.MapGet("/api/admin/users", [Authorize] () => new[]
{
    new { Id = 1, Name = "Alice", Role = "Admin" }
});

// VULNERABLE - missing [Authorize]!
app.MapGet("/api/admin/config", () => new
{
    ConnectionString = "Server=prod-db;Database=AppDb;User=sa;Password=P@ssw0rd!",
    ApiKey = "sk-live-abc123def456",
    SmtpPassword = "email-secret-789"
});

app.MapGet("/api/public", () => "Public endpoint");

app.Run("http://localhost:5000");
