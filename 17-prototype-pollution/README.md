# Demo 17: Prototype Pollution via lodash

## Overview

Prototype pollution is a JavaScript vulnerability where an attacker injects properties into `Object.prototype`, affecting **all** objects in the application. The vulnerable `lodash.merge()` function (versions < 4.17.16) recursively merges user-controlled input without filtering the `__proto__` key.

## How It Works

1. JavaScript objects inherit from `Object.prototype`
2. `lodash.merge()` follows `__proto__` during deep merge, writing to `Object.prototype`
3. After pollution, every newly created `{}` inherits the injected properties
4. This can escalate to authentication bypass, RCE, or denial of service

## Setup

```bash
npm install
node app.js
```

## Running the Attack

```bash
chmod +x attack.sh
./attack.sh
```

### Step-by-step

1. **Before attack** — `GET /api/check` returns `{ "isAdmin": false }`
2. **Pollute** — `POST /api/merge` with `{"__proto__":{"isAdmin":true}}`
3. **After attack** — `GET /api/check` now returns `{ "isAdmin": true }` even though this endpoint never received the payload

## Why It's Dangerous

- The pollution is **global** — it affects all objects for the lifetime of the process
- Any authorization check like `if (user.isAdmin)` on a new object will now pass
- Attackers can also inject properties like `constructor`, `toString`, or `shell` for RCE in certain frameworks

## Remediation

1. **Update lodash** to >= 4.17.16 (`npm audit fix`)
2. **Freeze the prototype**: `Object.freeze(Object.prototype)`
3. **Use `Object.create(null)`** for dictionaries that shouldn't inherit prototype
4. **Validate input** — reject keys like `__proto__`, `constructor`, `prototype`
5. **Use `Map`** instead of plain objects for user-controlled key-value data
