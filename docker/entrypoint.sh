#!/bin/sh
set -e
cd /app

if [ ! -f .env ]; then
    cp .env.example .env
fi
if ! grep -q '^APP_KEY=..*' .env; then
    bash ./basictisan key:generate
fi

bash ./basictisan build
bash ./basictisan migrate --seed

echo ""
echo "  READY."
echo "  Server running on [http://localhost:${APP_PORT:-8000}]."
echo ""
exec lighttpd -D -f /app/docker/lighttpd.conf
