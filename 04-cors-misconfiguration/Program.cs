var builder = WebApplication.CreateBuilder(args);

// VULNERABLE — allows every origin, header, and method
builder.Services.AddCors(options =>
{
    options.AddDefaultPolicy(policy =>
        policy.AllowAnyOrigin()
              .AllowAnyHeader()
              .AllowAnyMethod());
});

var app = builder.Build();
app.UseCors();

app.MapGet("/api/orders", () => new[]
{
    new { Id = 101, Customer = "Alice", Total = 1299.99, Status = "Shipped" },
    new { Id = 102, Customer = "Bob",   Total = 49.90,   Status = "Processing" },
    new { Id = 103, Customer = "Carol", Total = 520.00,  Status = "Delivered" }
});

app.MapGet("/api/public", () => "Public endpoint");

app.Run("http://localhost:5000");
