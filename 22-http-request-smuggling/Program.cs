var builder = WebApplication.CreateBuilder(args);

builder.WebHost.ConfigureKestrel(options =>
{
    options.ListenLocalhost(3000);
});

var app = builder.Build();

app.Use(async (ctx, next) =>
{
    Console.WriteLine($"[backend] {ctx.Request.Method} {ctx.Request.Path}");
    foreach (var header in ctx.Request.Headers)
        Console.WriteLine($"[backend]   {header.Key}: {header.Value}");
    await next();
});

app.MapMethods("/{**path}", new[] { "GET", "POST", "PUT", "DELETE" }, async (HttpContext ctx) =>
{
    string body = "";
    using (var reader = new StreamReader(ctx.Request.Body))
        body = await reader.ReadToEndAsync();

    return Results.Json(new
    {
        method = ctx.Request.Method,
        url = ctx.Request.Path.ToString(),
        body
    });
});

app.Run();
