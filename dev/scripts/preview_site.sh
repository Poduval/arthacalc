#!/bin/sh
# Build the pkgdown site and serve it for VS Code's built-in browser.
# Usage: sh dev/scripts/preview_site.sh [--no-build]
# PORT sets the port (default 8000). Ctrl+C stops the server.
set -eu
cd "$(dirname "$0")/../.."
port="${PORT:-8000}"

case "${1:-}" in
  "") Rscript -e 'pkgdown::build_site(preview = FALSE)' ;;
  --no-build) ;;
  *)
    echo "Unknown option: $1" >&2
    exit 1
    ;;
esac

if [ ! -f pkgdown-site/index.html ]; then
  echo "No site in pkgdown-site/: run without --no-build first" >&2
  exit 1
fi

echo
echo "Cmd+click to preview: http://localhost:$port/"
echo "Press Ctrl+C to stop."
exec python3 -m http.server "$port" --bind 127.0.0.1 --directory pkgdown-site
