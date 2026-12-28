#!/usr/bin/env bash
# Usage: tool/write_config.sh <customer|admin>
# Writes config/production.json from environment variables. Public values only.
set -euo pipefail

app="$1"
# The AL-HATAP projects. These values are public: every visitor receives them.
export SUPABASE_URL="${SUPABASE_URL:-https://pihhqodtccigchwxvweq.supabase.co}"
export SUPABASE_PUBLISHABLE_KEY="${SUPABASE_PUBLISHABLE_KEY:-sb_publishable_TmPATaP_rjqA_nGayqLhCQ_1F60ZY_J}"
export ONESIGNAL_APP_ID="${ONESIGNAL_APP_ID:-50f96c15-a522-4f70-b3f2-b7dcf4b55466}"
jq -n --arg app "$app" '{
  APP_ENV: "production",
  SUPABASE_URL: env.SUPABASE_URL,
  SUPABASE_PUBLISHABLE_KEY: env.SUPABASE_PUBLISHABLE_KEY,
  TURNSTILE_SITE_KEY: (env.TURNSTILE_SITE_KEY // "")
} + if $app == "customer" then {
  ONESIGNAL_APP_ID: (env.ONESIGNAL_APP_ID // ""),
  MAP_TILE_URL: (env.MAP_TILE_URL // "")
} else {} end' >"$(dirname "$0")/../apps/${app}_app/config/production.json"
