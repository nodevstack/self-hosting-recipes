# Self-host Nextcloud

Two fast paths:

1. **Contabo's free 1-click image** — Ubuntu 24.04 + Docker + Caddy (auto HTTPS) + Redis + MariaDB, ready in ~30 min. Easiest.
2. **Official [Nextcloud All-in-One](https://github.com/nextcloud/all-in-one)** — a Docker image managed from a web UI, with built-in Borg backups and optional Office/Talk. Most control.

**Gotchas that cost an evening:**
- `trusted_domains` — Nextcloud rejects any hostname not listed in its config; add your domain or you're locked out at first login.
- Back up **both** the data directory and the database dump — one without the other can't be restored.
- Raise PHP `memory_limit` to 512M; use Redis for caching/file-locking.

Sizing (pick by disk, not CPU), the honest self-host-vs-SaaS math, and the full walkthrough:
**https://nodevstack.com/guides/self-host-nextcloud-on-contabo/**
