#!/usr/bin/env sh
# Checks that this machine runs exactly what was shipped, then that every question loaded. Run it from this folder
# (prototype/) once `docker compose up -d` has started. The expected values are in ../VERIFY.md.
set -e
cd "$(dirname "$0")"
problems=0

echo "1. The files"
expected_tree=$(sed -n 's/^Prototype tree: `\([0-9a-f]*\)`.*/\1/p' ../VERIFY.md 2>/dev/null)
if git rev-parse --git-dir >/dev/null 2>&1; then
  tree=$(git rev-parse HEAD:prototype 2>/dev/null || echo none)
  if [ -n "$expected_tree" ] && [ "$tree" = "$expected_tree" ]; then
    echo "   prototype/ is the shipped version ($tree)"
  else
    echo "   PROBLEM: prototype/ is $tree, VERIFY.md expects $expected_tree. Pull the branch again."
    problems=$((problems + 1))
  fi
  if [ -n "$(git status --porcelain -- . 2>/dev/null | grep -v '^?? \.env$')" ]; then
    echo "   PROBLEM: files under prototype/ were changed on this machine:"
    git status --short -- . | grep -v '^?? \.env$' | head -10
    problems=$((problems + 1))
  else
    echo "   no local changes"
  fi
else
  echo "   not a git checkout: skipping the tree check (the hash check in step 2 still runs)"
fi
art=$(ls frontend/public/assets/cards/skills-n 2>/dev/null | wc -l | tr -d ' ')
expected_art=$(sed -n 's/^Creature images: `\([0-9]*\)`.*/\1/p' ../VERIFY.md 2>/dev/null)
if [ "$art" = "$expected_art" ]; then echo "   $art creature images"; else echo "   PROBLEM: $art creature images, expected $expected_art"; problems=$((problems + 1)); fi

echo "2. What the API runs"
if [ -z "$(docker compose ps -q api 2>/dev/null)" ]; then
  echo "   PROBLEM: the API isn't running here. Start it with 'docker compose up -d' from this folder."
  echo "   (Started under another name? Run: COMPOSE_PROJECT_NAME=NAME ./verify_install.sh)"
  exit 1
fi
if ! docker compose exec -T api python kg/verify_install.py; then
  echo "   If files show as CHANGED, rebuild the API from these files: docker compose up -d --build api"
  problems=$((problems + 1))
fi

echo "3. The questions"
if ! ./check_questions.sh; then problems=$((problems + 1)); fi

echo
if [ "$problems" -eq 0 ]; then echo "Everything matches VERIFY.md. Ready for the demo."; else echo "$problems step(s) found a problem. See VERIFY.md."; exit 1; fi
