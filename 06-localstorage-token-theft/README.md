# Demo 6: localStorage Token Theft vs HttpOnly Cookies

## Objective
Show that tokens in `localStorage` are trivially stolen by any XSS, while `HttpOnly` cookies are invisible to JavaScript.

## Prerequisites
- .NET 9 SDK

## Run
```bash
dotnet run
```

## Demo Steps
1. Open http://localhost:5000/localstorage-demo.html — vulnerable version
2. Open http://localhost:5000/httponly-demo.html — secure version
3. In the vulnerable page: store a token, then steal it
4. In the secure page: set cookie, then try to read it with JS — empty!
5. Check DevTools → Application → Cookies to see the HttpOnly flag

## Remediation
Store tokens in HttpOnly, Secure, SameSite=Strict cookies. Implement CSRF protection to mitigate the CSRF risk that cookies introduce.
