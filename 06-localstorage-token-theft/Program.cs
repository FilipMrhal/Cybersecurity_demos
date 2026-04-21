var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.UseStaticFiles();

app.MapGet("/set-cookie", (HttpContext ctx) =>
{
    ctx.Response.Cookies.Append("session_token", "eyJhbGciOiJIUzI1NiJ9.secure-session-demo", new CookieOptions
    {
        HttpOnly = true,
        Secure = false,
        SameSite = SameSiteMode.Strict,
        MaxAge = TimeSpan.FromHours(1)
    });
    return "HttpOnly cookie set!";
});

app.MapGet("/api/protected", (HttpContext ctx) =>
{
    var token = ctx.Request.Cookies["session_token"];
    if (!string.IsNullOrEmpty(token))
        return Results.Json(new { message = "Authenticated!", tokenPreview = token[..20] + "..." });
    return Results.Json(new { error = "No session cookie found" }, statusCode: 401);
});

app.Run("http://localhost:5000");
