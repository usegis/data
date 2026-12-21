#!/bin/sh
# Release notes for a tag: its message, then the counties whose files changed since the tag before it, in every state.
set -eu
cd "$(dirname "$0")/.."
tag=$1
git tag -l --format='%(contents)' "$tag"
prev=$(git describe --tags --abbrev=0 "$tag^" 2>/dev/null || true)
if [ -z "$prev" ]; then
  echo "First release: all $(cat */counties/index.json | jq -s 'map(length) | add') counties."
  exit 0
fi
# Each changed county as <state>/<county>: from the files that changed, and from each state's index.json.
files=$(git diff --name-only "$prev" "$tag" | grep -E '^[a-z]{2}/counties/[^/]+/' | cut -d/ -f1,3 || true)
listed=$(for index in */counties/index.json; do
  state=${index%%/*}
  { git show "$prev:$index" 2>/dev/null || echo '{}'; } | jq -r --arg s "$state" --slurpfile now "$index" \
    '. as $was | $now[0] | to_entries[] | select(.value != $was[.key]) | "\($s)/\(.key)"'
done)
changed=$(printf '%s\n%s\n' "$files" "$listed" | grep . | sort -u || true)
if [ -z "$changed" ]; then
  echo "No county's files changed since $prev."
  exit 0
fi
echo "Changed since $prev:"
echo
for entry in $changed; do
  state=${entry%/*}
  county=${entry#*/}
  name=$(jq -r --arg c "$county" '.[$c].name // "County \($c), now removed"' "$state/counties/index.json" 2>/dev/null || echo "County $county, now removed")
  echo "- $name (\`$state-$county.zip\`)"
done
echo
echo "Every other county's zip is the same as in $prev, with the same checksum in SHA256SUMS."
