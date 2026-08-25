# Back up a self-hosted n8n

`backup.sh` takes a nightly gzipped Postgres dump and keeps 14 days. Schedule it with cron:

```cron
30 3 * * * /opt/n8n/backup.sh >> /var/log/n8n-backup.log 2>&1
```

**The mistake that ruins restores:** backing up the database but not the encryption key. n8n encrypts every stored credential with `N8N_ENCRYPTION_KEY` — restore onto an instance with a different key and the credentials won't decrypt. Pin the key as an environment variable so every backup and restore uses the same one.

Restore, off-site copies (3-2-1) and testing your backup:
**https://nodevstack.com/guides/back-up-self-hosted-n8n/**
