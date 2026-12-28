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
# WebAssembly starts faster; other browsers get the JavaScript in the same build.
flutter build web --release --wasm --no-web-resources-cdn \
  --dart-define-from-file="$config"
engine="engine-$(sha256sum build/web/canvaskit/*.wasm | sha256sum | cut -c1-12)"
rm -f build/web/canvaskit/*.symbols build/web/canvaskit/*/*.symbols
rm -rf build/web/engine-*
mv build/web/canvaskit "build/web/$engine"
sed -i.bak "s/ENGINE_FOLDER/$engine/" build/web/flutter_bootstrap.js
rm build/web/flutter_bootstrap.js.bak
dart ../../tool/web_headers.dart "$app" "$config" build/web/_headers
# Flutter's own worker only removes itself; sw.js took its place.
rm -f build/web/flutter_service_worker.js
