#!/usr/bin/env bash
# Usage: tool/write_config.sh <customer|admin>
# Writes config/production.json from environment variables. Public values only.
set -euo pipefail

app="$1"
: "${SUPABASE_URL:?is not set}" "${SUPABASE_PUBLISHABLE_KEY:?is not set}"
jq -n --arg app "$app" '{
  APP_ENV: "production",
  SUPABASE_URL: env.SUPABASE_URL,
  SUPABASE_PUBLISHABLE_KEY: env.SUPABASE_PUBLISHABLE_KEY
} + if $app == "customer" then {
  ONESIGNAL_APP_ID: (env.ONESIGNAL_APP_ID // ""),
  MAP_TILE_URL: (env.MAP_TILE_URL // "")
} else {} end' >"$(dirname "$0")/../apps/${app}_app/config/production.json"
