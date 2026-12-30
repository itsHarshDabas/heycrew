#!/bin/sh
# Makes .env with new secrets. It never touches one that is already there.
set -eu
cd "$(dirname "$0")"
if [ -e .env ]; then
  echo ".env is already there, so nothing was changed."
  exit 1
fi
new() { head -c 48 /dev/urandom | base64 | tr -d '\n=+/'; }
umask 077
cat > .env <<END
# Your domain. The app runs there, and the hub for phones and PCs on api.<domain>.
DOMAIN=
# Any mail provider that gives you SMTP. Sign-in codes go out through it.
SMTP_HOST=
SMTP_PORT=587
SMTP_USER=
SMTP_PASSWORD=
SMTP_FROM=

DATABASE_PASSWORD=$(new)
SERVICE_SECRET=$(new)
EMAIL_PEPPER=$(new)
JWT_KEY=$(new)
JWT_PEPPER=$(new)
END
echo "Made deploy/.env. Fill in your domain and your mail provider, then run: docker compose up -d --build"
