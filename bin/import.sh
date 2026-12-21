#!/bin/sh
# Copies one state's build in from a folder named for the state, as street-ranges writes it (out/nv/):
# each county's files into <state>/counties/<county>/, its entry into <state>/counties/index.json,
# and the county pages into docs/<state>/. Counties already here and not in the build are kept.
# Usage: bin/import.sh ../usegis-street-ranges/out/nv
set -eu
[ $# -eq 1 ] || { echo "Usage: bin/import.sh <build folder named for its state, such as out/nv>" >&2; exit 1; }
src=$(cd "$1" && pwd)
state=$(basename "$src")
cd "$(dirname "$0")/.."
case $state in
  [a-z][a-z]) ;;
  *) echo "bin/import.sh: $1 should be named for a state, such as out/nv" >&2; exit 1 ;;
esac
[ -f "$src/counties/index.json" ] || { echo "bin/import.sh: no counties/index.json in $1" >&2; exit 1; }

mkdir -p "$state/counties"
index=$state/counties/index.json
[ -f "$index" ] || echo '{}' > "$index"
for dir in "$src"/counties/*/; do
  county=$(basename "$dir")
  rm -rf "${state:?}/counties/${county:?}"
  cp -R "$src/counties/$county" "$state/counties/"
done
# One county to a line, in order, as California's index.json is written.
jq -s -r '.[0] * .[1] | to_entries | sort_by(.key) | map("  \(.key | tojson): \(.value | tojson)") | "{\n" + join(",\n") + "\n}"' \
  "$index" "$src/counties/index.json" > "$index.new"
mv "$index.new" "$index"

if [ -d "$src/docs" ]; then
  mkdir -p "docs/$state"
  cp "$src"/docs/*.md "docs/$state/"
fi
count=$(jq length "$src/counties/index.json")
echo "Imported $count $([ "$count" -eq 1 ] && echo county || echo counties) into $state/counties/; now run bin/index-pages.sh"
