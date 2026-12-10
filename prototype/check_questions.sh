#!/usr/bin/env sh
# Checks that every knowledge-graph question is loaded on this machine, and loads the demo's own questions if they
# are missing. Run it from this folder (prototype/) once `docker compose up` has started. Safe to run any number of
# times: it only adds what is missing. See QUESTIONS_SETUP.md.
set -e
cd "$(dirname "$0")"

if [ -z "$(docker compose ps -q api 2>/dev/null)" ]; then
  echo "The API container isn't running in this compose project. Start it with 'docker compose up' from this folder."
  echo "If you started it under another name (docker compose -p NAME up), run: COMPOSE_PROJECT_NAME=NAME ./check_questions.sh"
  exit 1
fi

echo "Waiting for the API to finish starting (the first start loads the graph and can take a few minutes)..."
tries=0
until docker compose exec -T api python -c "import urllib.request as u; u.urlopen('http://127.0.0.1:8000/api/health', timeout=5)" >/dev/null 2>&1; do
  tries=$((tries + 1))
  if [ "$tries" -gt 180 ]; then
    echo "The API hasn't answered for 15 minutes. Look at its log: docker compose logs --tail 50 api"
    exit 1
  fi
  sleep 5
done

echo "Loading the demo questions if they are missing..."
loaded=$(docker compose exec -T api python -c "from prototype.api import db; print(' '.join(db.apply_demo_questions()))")
if [ -n "$loaded" ]; then
  echo "  loaded: $loaded. Restarting the API so practice picks them up..."
  docker compose restart api >/dev/null
  until docker compose exec -T api python -c "import urllib.request as u; u.urlopen('http://127.0.0.1:8000/api/health', timeout=5)" >/dev/null 2>&1; do
    sleep 5
  done
else
  echo "  already there."
fi

q() { docker compose exec -T db psql -U plux -d plux -At -c "$1"; }
total=$(q "SELECT count(*) FROM kg_questions")
release=$(q "SELECT coalesce(max(version), 0) FROM bank_releases")
active=$(q "SELECT count(*) FROM kg_questions WHERE bank_version = (SELECT max(version) FROM bank_releases)")
demo=$(q "SELECT count(*) FROM kg_questions WHERE id LIKE 'demo%'")
bank=$(q "SELECT CASE WHEN to_regclass('cl_item') IS NULL THEN 0 ELSE (SELECT count(*) FROM cl_item) END")

echo
echo "Questions in the graph:        $total"
echo "Active bank release:           v$release ($active questions in it)"
echo "Demo questions:                $demo (expected 97)"
echo "Questions practice can ask:    $bank"
echo

ok=1
[ "$release" -ge 63 ] && [ "$active" -gt 10000 ] || { ok=0; echo "PROBLEM: the bank release is not active. See 'If a check fails' in QUESTIONS_SETUP.md."; }
[ "$demo" -ge 97 ] || { ok=0; echo "PROBLEM: demo questions missing. See 'If a check fails' in QUESTIONS_SETUP.md."; }
[ "$bank" -gt 10000 ] || { ok=0; echo "PROBLEM: practice has few questions. Run: docker compose restart api, then this script again."; }
[ "$ok" = 1 ] && echo "All questions are loaded."
[ "$ok" = 1 ]
