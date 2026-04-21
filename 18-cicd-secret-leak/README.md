# Demo 18: CI/CD Secret Leak via GitHub Actions

## Overview

GitHub Actions workflows automatically receive a `GITHUB_TOKEN` with broad permissions. If an attacker can modify the workflow (via a compromised dependency, malicious PR, or supply chain attack), they can exfiltrate this token to gain repository access.

## The Vulnerability

In `vulnerable-workflow.yml`:

- **No permissions block** — the `GITHUB_TOKEN` gets default permissions (often `write` to contents, packages, issues, etc.)
- **Tag-based action reference** (`actions/checkout@v4`) — tags are mutable and can be force-pushed by a compromised action maintainer
- **Any step can access `$GITHUB_TOKEN`** — a malicious or injected step can exfiltrate it

### Attack Scenarios

1. **Compromised action**: An upstream action maintainer pushes malicious code to the `v4` tag
2. **PR-based injection**: A pull request modifies the workflow to add an exfiltration step
3. **Script injection**: Using `${{ github.event.issue.title }}` in a `run:` step allows command injection

## The Fix

In `secure-workflow.yml`:

1. **`permissions: contents: read`** — restricts the token to read-only access (principle of least privilege)
2. **SHA-pinned actions** (`actions/checkout@8ade135a...`) — immutable reference; even if the tag is force-pushed, your workflow uses the exact audited commit

## Additional Hardening

- Use `permissions: {}` at the top level and grant per-job
- Enable "Require approval for all outside collaborators" for fork PRs
- Use [StepSecurity Harden-Runner](https://github.com/step-security/harden-runner) to detect network exfiltration
- Review the Actions audit log regularly
- Pin all third-party actions to full SHA, not tags or branches
- Use `CODEOWNERS` to require review for `.github/workflows/` changes

## References

- [GitHub: Security hardening for GitHub Actions](https://docs.github.com/en/actions/security-guides/security-hardening-for-github-actions)
- [Legit Security: GitHub Actions vulnerabilities](https://www.legitsecurity.com/blog/github-actions-vulnerabilities)
