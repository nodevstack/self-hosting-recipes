# Self-hosted n8n (Docker + PostgreSQL)

A production-ready starting point for n8n with a real database.

```bash
docker compose up -d
```

Then put a reverse proxy (Caddy is easiest — automatic HTTPS) in front, terminating TLS on 443 and proxying to n8n on `127.0.0.1:5678`.

**Don't skip:**
- Set `N8N_WEBHOOK_URL` to your public `https://` domain (it replaces the deprecated `WEBHOOK_URL`) and `N8N_PROXY_HOPS=1`.
- Pin `N8N_ENCRYPTION_KEY` to a known value — your credential backups are useless without it.
- HTTPS is mandatory once you use OAuth credentials.

Full walkthrough with the reverse-proxy setup and the 1-click alternative:
**https://nodevstack.com/guides/self-host-n8n-on-contabo/** (or [on DigitalOcean](https://nodevstack.com/guides/self-host-n8n-on-digitalocean/)).
