using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Authorization;
using Microsoft.IdentityModel.Tokens;
using System.Text;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(opt =>
    {
        opt.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuerSigningKey = false, // VULNERABLE!
            ValidateIssuer = false,
            ValidateAudience = false,
            IssuerSigningKey = new SymmetricSecurityKey(
                Encoding.UTF8.GetBytes("ThisIsASecretKeyForDemoPurposesOnly1234!"))
        };
    });

builder.Services.AddAuthorization();

var app = builder.Build();
app.UseAuthentication();
app.UseAuthorization();

app.MapGet("/api/admin/users", [Authorize] () => new[]
{
    new { Id = 1, Name = "Alice", Role = "Admin", Email = "alice@company.com" },
    new { Id = 2, Name = "Bob", Role = "User", Email = "bob@company.com" }
});

app.MapGet("/api/public", () => "Public endpoint - no auth needed");

app.Run("http://localhost:5000");
