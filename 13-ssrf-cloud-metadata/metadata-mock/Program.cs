var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/{**path}", (HttpContext ctx) =>
{
    Console.WriteLine($"[metadata] {ctx.Request.Method} {ctx.Request.Path}");

    if (ctx.Request.Path.ToString().Contains("security-credentials"))
    {
        return Results.Json(new
        {
            AccessKeyId = "ASIAIOSFODNN7EXAMPLE",
            SecretAccessKey = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY",
            Token = "FwoGZXIvYXdzEBYaDHqa0AP...",
            Expiration = "2026-04-20T20:00:00Z"
        });
    }

    return Results.Text("my-iam-role");
});

app.Run("http://localhost:8888");
