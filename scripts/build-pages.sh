#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
# Always use a new directory. Never mix the redirect with an old app build.
out=$(mktemp -d)
touch "$out/.nojekyll"
cat > "$out/index.html" <<'HTML'
<!doctype html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8">
  <meta name="referrer" content="no-referrer">
  <meta name="robots" content="noindex,nofollow">
  <meta http-equiv="Content-Security-Policy" content="default-src 'none'; base-uri 'none'; form-action 'none'">
  <meta http-equiv="refresh" content="0; url=https://hrt-tracker.jiyouyang36.workers.dev/">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>Oyama HRT Tracker</title>
</head>
<body>
  <p>即将前往 <a href="https://hrt-tracker.jiyouyang36.workers.dev/" rel="noreferrer">Oyama HRT Tracker</a>。</p>
</body>
</html>
HTML
printf '%s\n' "$out"
