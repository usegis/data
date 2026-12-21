#!/bin/sh
# Builds dist/: a zip for each county, one with every county for each state, and SHA256SUMS. The same files always
# make the same bytes, so a county whose files didn't change keeps its checksum from one release to the next.
set -eu
cd "$(dirname "$0")/.."
root=$(pwd)
export TZ=UTC LC_ALL=C
rm -rf dist
mkdir -p dist/stage

pack() {
  (cd "$2" && find . -type f -exec touch -t 202001010000 {} + && find . -type f | sed 's|^\./||' | sort | zip -q -X -D -@ "$root/dist/$1")
}

for index in */counties/index.json; do
  state=${index%%/*}
  for dir in "$state"/counties/*/; do
    county=$(basename "$dir")
    stage=dist/stage/$state-$county/$state/counties
    mkdir -p "$stage"
    cp -R "$state/counties/$county" "$stage/"
    jq -c --arg c "$county" '{($c): .[$c]}' "$index" > "$stage/index.json"
    pack "$state-$county.zip" "dist/stage/$state-$county"
  done
  mkdir -p "dist/stage/$state-all"
  cp -R "$state" "dist/stage/$state-all/"
  pack "$state-all.zip" "dist/stage/$state-all"
done
rm -rf dist/stage
(cd dist && sha256sum -- *.zip > SHA256SUMS)
