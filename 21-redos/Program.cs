using System.Diagnostics;
using System.Text.RegularExpressions;

var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

var vulnerableRegex = new Regex(@"^([a-zA-Z0-9]+)+@example\.com$");

app.MapGet("/vulnerable", (string? email) =>
{
    email ??= "";
    var sw = Stopwatch.StartNew();
    var valid = vulnerableRegex.IsMatch(email);
    sw.Stop();
    return Results.Json(new { valid, elapsed_ms = sw.ElapsedMilliseconds, endpoint = "vulnerable" });
});

app.MapGet("/fixed", (string? email) =>
{
    email ??= "";
    if (email.Length > 100)
        return Results.Json(new { error = "Input too long" });

    var sw = Stopwatch.StartNew();
    var valid = Regex.IsMatch(email, @"^[a-zA-Z0-9]+@example\.com$",
        RegexOptions.None, TimeSpan.FromSeconds(2));
    sw.Stop();
    return Results.Json(new { valid, elapsed_ms = sw.ElapsedMilliseconds, endpoint = "fixed" });
});

app.Run("http://localhost:5000");
