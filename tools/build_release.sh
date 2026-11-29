#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/dist"

rm -rf "$OUT"
mkdir -p "$OUT"

( cd "$ROOT/apworld" && zip -q -r -X "$OUT/oddworld_exoddus.apworld" oddworld_exoddus \
    -x "*/__pycache__/*" "*.pyc" "oddworld_exoddus/test/*" )

( cd "$ROOT/tracker/oddworld_exoddus" && zip -q -r -X "$OUT/oddworld_exoddus_tracker.zip" . -x "*.xcf" )

unzip -l "$OUT/oddworld_exoddus.apworld" | grep -q "oddworld_exoddus/archipelago.json"
unzip -l "$OUT/oddworld_exoddus_tracker.zip" | grep -q " manifest.json"

echo "Built ${NEW_VERSION:-unversioned}:"; ls -l "$OUT"