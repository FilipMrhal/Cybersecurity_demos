# Demo 5: XSS via dangerouslySetInnerHTML

## Run
```bash
python3 -m http.server 8080
```
Open `http://localhost:8080/index.html`.

## Attack
1. The page loads with a pre-seeded malicious comment from "Mallory" that fires `alert()`.
2. Type your own payload in the input box, e.g. `<img src=x onerror="alert(1)" />`.

## Expected
- **Vulnerable section** (dangerouslySetInnerHTML): HTML is rendered and scripts execute.
- **Safe section** (normal React text): HTML tags are displayed as plain text.

## Remediation
- Never use `dangerouslySetInnerHTML` with user input.
- Use a sanitization library like [DOMPurify](https://github.com/cure53/DOMPurify) if raw HTML is truly needed.
- Rely on React's default text escaping.
