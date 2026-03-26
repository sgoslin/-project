#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing Homebridge, UI, Wyze plugin, and pm2..."
npm install -g \
  homebridge \
  homebridge-config-ui-x \
  homebridge-wyze-smart-home \
  pm2

echo ""
echo "==> Setting up .env credentials file..."
if [ ! -f "$SCRIPT_DIR/.env" ]; then
  cp "$SCRIPT_DIR/.env.example" "$SCRIPT_DIR/.env"
  echo "    Created .env from .env.example"
  echo "    ACTION REQUIRED: Open .env and fill in your Wyze credentials before running start.sh"
else
  echo "    .env already exists — skipping"
fi

echo ""
echo "==> Registering Homebridge as a pm2 process..."
cd "$SCRIPT_DIR"
pm2 start "$SCRIPT_DIR/start.sh" --name homebridge --interpreter bash || true

echo ""
echo "==> Saving pm2 process list..."
pm2 save

echo ""
echo "============================================================"
echo "NEXT STEPS:"
echo ""
echo "  1. Fill in your Wyze credentials in .env (if not done yet)"
echo "     WYZE_KEY_ID and WYZE_API_KEY come from:"
echo "     https://developer-api-console.wyze.com/#/apikey/view"
echo ""
echo "  2. To start Homebridge on every boot (no login required),"
echo "     run the command printed by:"
echo "       pm2 startup"
echo "     (It looks like: sudo env PATH=... pm2 startup launchd -u ...)"
echo ""
echo "  3. Access the Homebridge web UI at:"
echo "     http://localhost:8581  (default login: admin / admin)"
echo ""
echo "  4. In the iOS Home app, tap + → Add Accessory → enter PIN:"
echo "     031-45-154"
echo "============================================================"
