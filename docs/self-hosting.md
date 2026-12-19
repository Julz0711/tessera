# Self-hosting on your own server (Docker + Cloudflare Tunnel + Neon)

1. Install Docker with the compose plugin (CasaOS already has it).
2. `git clone --branch feat/game https://github.com/Julz0711/tessera && cd tessera`
3. `cp deploy/env.example .env` and fill it in (`DATABASE_URL` from Neon, `AUTH_SECRET` from Render, legal details).
4. `docker compose up -d --build` — the app now listens on port 3000.
5. Cloudflare Zero Trust → Networks → Tunnels → your existing tunnel → Public hostname:
   `tessera.gtkncht.com` → service `http://localhost:3000` (use `http://<server-ip>:3000` if the tunnel runs in a container).
   Cloudflare creates the DNS record itself and it wins over the `*.gtkncht.com` wildcard. WebSockets work by default.
6. Google/Discord sign-in: add `https://tessera.gtkncht.com/api/auth/callback/google` (and `/discord`) as redirect URLs.
7. Once it works, delete the Render service.

Update: `git pull && docker compose up -d --build`.
