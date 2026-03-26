#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Load credentials from .env
if [ -f "$SCRIPT_DIR/.env" ]; then
  set -a
  # shellcheck source=/dev/null
  source "$SCRIPT_DIR/.env"
  set +a
else
  echo "ERROR: .env file not found. Copy .env.example to .env and fill in your credentials."
  exit 1
fi

# Generate config.json from template by substituting env vars
envsubst < "$SCRIPT_DIR/homebridge/config.template.json" > "$SCRIPT_DIR/homebridge/config.json"

# Start Homebridge using this directory as the storage path
exec homebridge -U "$SCRIPT_DIR/homebridge"
