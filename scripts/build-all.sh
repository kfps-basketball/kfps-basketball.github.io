#!/usr/bin/env bash
# Builds every year folder (2026/, 2027/, ...) into _site/<year>/.
set -euo pipefail
shopt -s nullglob
cd "$(dirname "$0")/.."

rm -rf _site
mkdir _site
cp site/* _site/

for dir in 20[0-9][0-9]/; do
  year="${dir%/}"
  echo "=== Building $year"
  (cd "$year" && npm ci && npm run build)
  cp -R "$year/dist" "_site/$year"
done
