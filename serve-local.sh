#!/usr/bin/env sh
# Serves public/ as the site root (same layout as Vercel output).
set -e
cd "$(dirname "$0")" || exit 1
PORT="${PORT:-8080}"

if command -v lsof >/dev/null 2>&1; then
  if lsof -nP -iTCP:"$PORT" -sTCP:LISTEN >/dev/null 2>&1; then
    echo "Port $PORT is already in use."
    echo "  Try: PORT=8765 ./serve-local.sh"
    exit 1
  fi
fi

echo ""
echo "  http://127.0.0.1:${PORT}/"
echo "  http://127.0.0.1:${PORT}/it-automations.html"
echo ""
exec python3 -m http.server "$PORT" --bind 0.0.0.0 --directory public
