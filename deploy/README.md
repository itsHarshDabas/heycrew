# Run the hub yourself

HeyCrew's hub is an ordinary server with a Postgres database. It runs on any machine with Docker, without Serverpod Cloud.

1. Point two DNS names at the server: `example.com` and `api.example.com`.
2. Run `./secrets.sh`. Then open `.env` and fill in your domain and your mail provider.
3. Run `docker compose up -d --build`. The first build takes a few minutes and needs about 4 GB of memory.

Your page is at `https://example.com`. Connect a PC with `heycrew start --hub https://api.example.com/`.
On the phone, tap "Use your own hub" on the first screen and type `https://api.example.com/`.

**Update:** `git pull`, then step 3 again. The database is brought up to date when the hub starts.

**Back up:** `docker compose exec database pg_dump -U heycrew heycrew > backup.sql`. Keep `.env` safe too. Without it everybody has to sign in again.

**Move here from Serverpod Cloud:** accounts and logs stay behind, so sign in again and connect each PC with a new code. The app and the gateway only need the new address.
