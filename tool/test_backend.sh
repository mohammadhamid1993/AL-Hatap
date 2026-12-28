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

# The functions run again with test secrets, talking to a stand-in for OneSignal
# that the tests start on this machine.
export PUSH_SECRET=test-push WEBHOOK_SECRET=test-webhook ONESIGNAL_PORT=8799
settings="$(mktemp)"
cat >"$settings" <<EOF
PUSH_SECRET=$PUSH_SECRET
ONESIGNAL_WEBHOOK_SECRET=$WEBHOOK_SECRET
ONESIGNAL_APP_ID=test-app
ONESIGNAL_REST_API_KEY=test-key
ONESIGNAL_API_URL=http://host.docker.internal:$ONESIGNAL_PORT
CUSTOMER_APP_URL=https://app.example.com
ADMIN_APP_URL=https://panel.example.com
EOF
log="$(mktemp)"
supabase functions serve --env-file "$settings" >"$log" 2>&1 &
serving=$!
trap 'kill $serving 2>/dev/null || true; rm -f "$settings" "$log"' EXIT
for _ in $(seq 60); do
  [[ "$(curl -s -o /dev/null -w '%{http_code}' -X POST \
    "$API_URL/functions/v1/push")" == 401 ]] && break
  sleep 1
done

(cd supabase/tests/api && dart test --concurrency=1)
