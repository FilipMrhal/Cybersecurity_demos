var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

// VULNERABLE — fetches any URL the user provides, including internal/metadata endpoints
app.MapGet("/api/preview", async (string? url) =>
{
    if (string.IsNullOrEmpty(url))
        return Results.BadRequest(new { error = "url parameter required" });

    try
    {
        using var client = new HttpClient();
        var content = await client.GetStringAsync(url);
        return Results.Json(new { url, content });
    }
    catch (Exception ex)
    {
        return Results.Json(new { error = ex.Message }, statusCode: 500);
    }
});

app.Run("http://localhost:5000");
