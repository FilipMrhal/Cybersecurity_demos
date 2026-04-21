var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

const string PageHtml = """
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>CSP Demo</title>
  <style>
    body { font-family: system-ui, sans-serif; max-width: 700px; margin: 2rem auto; }
    .result { padding: 1rem; border-radius: 8px; margin: 1rem 0; }
    .success { background: #d4edda; border: 1px solid #28a745; }
    .blocked { background: #f8d7da; border: 1px solid #dc3545; }
    pre { background: #2d2d2d; color: #00ff41; padding: 1rem; border-radius: 8px; }
    a { display: inline-block; margin: 0.5rem; padding: 0.5rem 1rem; background: #0d6efd;
        color: white; text-decoration: none; border-radius: 4px; }
  </style>
</head>
<body>
  <h1>Content Security Policy Demo</h1>
  <p><strong>Current page:</strong> <code id="url"></code></p>
  <a href="/without-csp">Without CSP</a>
  <a href="/with-csp">With CSP</a>

  <h2>Inline Script Test</h2>
  <div id="inline-result" class="result blocked">Inline script did NOT execute (blocked by CSP).</div>
  <script>
    document.getElementById('inline-result').className = 'result success';
    document.getElementById('inline-result').textContent = 'Inline script EXECUTED successfully!';
  </script>

  <h2>Dynamic Script Injection Test</h2>
  <div id="dynamic-result" class="result blocked">Dynamic script injection did NOT execute.</div>
  <button onclick="injectScript()">Try Inject Script</button>
  <script>
    document.getElementById('url').textContent = location.href;
    function injectScript() {
      try {
        var s = document.createElement('script');
        s.textContent = 'document.getElementById("dynamic-result").className="result success";' +
          'document.getElementById("dynamic-result").textContent="Dynamic script EXECUTED!";';
        document.body.appendChild(s);
      } catch(e) {
        document.getElementById('dynamic-result').textContent = 'Blocked: ' + e.message;
      }
    }
  </script>

  <h2>Check Browser Console</h2>
  <pre>Open DevTools (F12) → Console tab to see CSP violation reports.</pre>
</body>
</html>
""";

app.MapGet("/without-csp", (HttpContext ctx) =>
{
    ctx.Response.ContentType = "text/html";
    return Results.Content(PageHtml, "text/html");
});

app.MapGet("/with-csp", (HttpContext ctx) =>
{
    ctx.Response.Headers["Content-Security-Policy"] = "default-src 'self'; script-src 'none'; style-src 'unsafe-inline'";
    return Results.Content(PageHtml, "text/html");
});

app.MapGet("/", () => Results.Redirect("/without-csp"));

app.Run("http://localhost:5000");
