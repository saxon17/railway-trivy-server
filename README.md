# Trivy Vulnerability Scanner Server (1-Click Railway Template)

Deploy a centralized, always-on **Aqua Trivy Server** on Railway with **Token Authentication**, **Persistent Vulnerability DB Cache Volume**, and **`/healthz` healthchecks** in one click.

## Why Run Trivy in Server Mode on Railway?

Running `trivy image` standalone in GitHub Actions, GitLab CI, or Jenkins downloads a ~50–500MB vulnerability database on every runner and frequently hits GitHub Container Registry rate limits.

By pointing your CI pipelines to a centralized **Trivy Server** on Railway:
- **10x Faster CI/CD Security Scans**: Vulnerability DBs stay warm in a persistent Railway Volume (`/root/.cache`).
- **Zero Registry Rate Limits**: Only the central server syncs DB updates on schedule.
- **Built-in Token Auth**: Protected out of the box via auto-generated `TRIVY_TOKEN`.

## Environment Variables

| Variable | Required | Description |
| :--- | :--- | :--- |
| `TRIVY_TOKEN` | Recommended | Secret token required by clients (`--token`). Railway auto-generates a secure value on deploy. |
| `TRIVY_CACHE_DIR` | Optional | Defaults to `/root/.cache`. Attach a Railway Volume here so vulnerability DBs persist across redeploys. |
| `PORT` | Auto | Automatically injected by Railway (`8080` fallback). |

## Quick Usage (GitHub Actions / Local CLI)

```bash
trivy image \
  --server https://your-service.up.railway.app \
  --token "$TRIVY_TOKEN" \
  --severity HIGH,CRITICAL \
  alpine:3.20
```

## Health Check

```bash
curl -f https://your-service.up.railway.app/healthz
```
