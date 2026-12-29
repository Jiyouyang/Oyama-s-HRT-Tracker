#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
: "${VITE_API_ORIGIN:?Set the public Worker origin}"
case "$VITE_API_ORIGIN" in
  https://*|http://127.0.0.1:*) ;;
  *) echo 'Expected HTTPS or local test server' >&2; exit 1 ;;
esac
VITE_DISABLE_AVATARS=true npm run build -- --base=/Oyama-s-HRT-Tracker/ --outDir dist-pages
mkdir -p dist-pages/share
sed 's|<head>|<head><meta name="referrer" content="no-referrer"><meta name="robots" content="noindex,nofollow,noarchive">|' dist-pages/index.html > dist-pages/share/index.html
touch dist-pages/.nojekyll
