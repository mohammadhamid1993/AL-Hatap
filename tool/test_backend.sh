#!/usr/bin/env bash
# Rebuilds the local database from the migrations and runs every backend test.
# Needs Docker, and the local stack: supabase start
# WARNING: erases the local database. It never touches a hosted project.
set -euo pipefail
cd "$(dirname "$0")/.."

supabase db reset --local
supabase test db supabase/tests/database

# The API tests commit, so they run last.
status="$(supabase status --output env 2>/dev/null)"
value() { sed -n "s/^$1=\"\(.*\)\"$/\1/p" <<<"$status"; }
export API_URL PUBLISHABLE_KEY SECRET_KEY
API_URL="$(value API_URL)"
PUBLISHABLE_KEY="$(value PUBLISHABLE_KEY)"
SECRET_KEY="$(value SECRET_KEY)"
[[ "$API_URL" == http://127.0.0.1:* ]] || { echo "Not a local API: $API_URL" >&2; exit 1; }

(cd supabase/tests/api && dart test)
