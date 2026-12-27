#!/usr/bin/env bash
# Usage: tool/build_web.sh <customer|admin> [environment]
# Builds a web app with apps/<app>_app/config/<environment>.json.
set -euo pipefail

app="${1:-}"
environment="${2:-production}"
case "$app" in
  customer | admin) ;;
  *)
    echo "Usage: $0 <customer|admin> [environment]" >&2
    exit 64
    ;;
esac

cd "$(dirname "$0")/../apps/${app}_app"
config="config/${environment}.json"
if [[ ! -f "$config" ]]; then
  echo "Missing apps/${app}_app/${config}. Copy config/example.json and fill it in." >&2
  exit 66
fi

# CanvasKit is bundled so the app does not depend on Google's CDN at runtime.
flutter build web --release --no-web-resources-cdn \
  --dart-define-from-file="$config"
dart ../../tool/web_headers.dart "$app" "$config" build/web/_headers
# Flutter's own worker only removes itself; sw.js took its place.
rm -f build/web/flutter_service_worker.js
