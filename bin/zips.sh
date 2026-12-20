#!/bin/sh
# Builds dist/: a zip for each county, ca-all.zip and SHA256SUMS. The same files always make the same bytes.
set -eu
cd "$(dirname "$0")/.."
root=$(pwd)
export TZ=UTC LC_ALL=C
rm -rf dist
mkdir -p dist/stage

pack() {
  (cd "$2" && find . -type f -exec touch -t 202001010000 {} + && find . -type f | sed 's|^\./||' | sort | zip -q -X -D -@ "$root/dist/$1")
}

for dir in ca/counties/*/; do
  county=$(basename "$dir")
  stage=dist/stage/$county/ca/counties
  mkdir -p "$stage"
  cp -R "ca/counties/$county" "$stage/"
  jq -c --arg c "$county" '{($c): .[$c]}' ca/counties/index.json > "$stage/index.json"
  pack "ca-$county.zip" "dist/stage/$county"
done
mkdir -p dist/stage/all
cp -R ca dist/stage/all/
pack ca-all.zip dist/stage/all
rm -rf dist/stage
(cd dist && sha256sum ca-*.zip > SHA256SUMS)
