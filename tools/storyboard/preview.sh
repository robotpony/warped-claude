#!/bin/sh
# Previews the storyboards on this site's fixed port (home/rules/site-ports.md).
set -e
cd "$(dirname "$0")"
if lsof -nP -iTCP:1325 -sTCP:LISTEN >/dev/null 2>&1; then
  echo "Port 1325 is in use. If it's an old storyboard preview, stop that one first." >&2
  exit 1
fi
exec hugo server --bind 127.0.0.1 --port 1325 --renderToMemory
