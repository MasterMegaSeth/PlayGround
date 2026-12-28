#!/usr/bin/env bash
set -euo pipefail
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$PROJECT_DIR"
: "${OPENCODE_WEB_DIR:?OPENCODE_WEB_DIR must be set by the worker}"
PORT="${PORT:-3000}"
export PORT
/usr/bin/time -p npm install --no-audit --no-fund
/usr/bin/time -p npm run build
/usr/bin/time -p mkdir -p "$OPENCODE_WEB_DIR"
/usr/bin/time -p bash -c 'printf "{\"project\":\"%s\",\"directory\":\"%s/dist\"}\n" "$1" "$1" > "$2/deployment-output.json"' _ "$PROJECT_DIR" "$OPENCODE_WEB_DIR"
export STATIC_DIR="$PROJECT_DIR/dist"
exec /usr/bin/time -p npm run start
