# Self-hosting on your own server

1. Point a DNS `A` (and `AAAA`) record for `tessera.gtkncht.com` at the server. Open ports 80 and 443.
2. Install Docker with the compose plugin.
3. `git clone --branch feat/game https://github.com/Julz0711/tessera && cd tessera`
4. `cp deploy/env.example .env` and fill it in (`AUTH_SECRET`, `POSTGRES_PASSWORD`, legal details).
5. `docker compose up -d --build`. Caddy fetches the HTTPS certificate automatically.
6. Google/Discord sign-in: add `https://tessera.gtkncht.com/api/auth/callback/google` (and `/discord`) as redirect URLs.

## Moving data from Neon

```sh
pg_dump "$NEON_DATABASE_URL" --no-owner --no-acl -Fc -f tessera.dump
docker compose up -d db
docker compose exec -T db pg_restore -U tessera -d tessera --no-owner < tessera.dump
docker compose up -d --build
```

Do this while nobody is playing, then switch DNS. Back up with `docker compose exec db pg_dump -U tessera tessera > backup.sql`.
Update: `git pull && docker compose up -d --build`.
