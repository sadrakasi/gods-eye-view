#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

HOST="${HOST:-0.0.0.0}"
PORT="${PORT:-4173}"

if [[ -z "${GOOGLE_MAPS_API_KEY:-}" ]]; then
  echo "error: GOOGLE_MAPS_API_KEY is required for production."
  echo "Set it in your hosting provider's environment variables."
  exit 1
fi

if [[ ! -d dist ]]; then
  echo "error: dist/ not found. Run npm run build before npm run start."
  exit 1
fi

echo "Starting God's Eye View on http://${HOST}:${PORT}/"

exec env HOST="${HOST}" PORT="${PORT}" npm run preview -- --host "${HOST}" --port "${PORT}"
