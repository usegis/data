#!/bin/sh
# Release notes for a tag: its message, then the counties whose files changed since the tag before it.
set -eu
cd "$(dirname "$0")/.."
tag=$1
git tag -l --format='%(contents)' "$tag"
prev=$(git describe --tags --abbrev=0 "$tag^" 2>/dev/null || true)
if [ -z "$prev" ]; then
  echo "First release: all $(jq length ca/counties/index.json) counties."
  exit 0
fi
files=$(git diff --name-only "$prev" "$tag" -- ca/counties | cut -d/ -f3 | grep -E '^[0-9]{2}$' || true)
listed=$(git show "$prev:ca/counties/index.json" | jq -r --slurpfile now ca/counties/index.json \
  '. as $was | $now[0] | to_entries[] | select(.value != $was[.key]) | .key')
changed=$(printf '%s\n%s\n' "$files" "$listed" | grep . | sort -u || true)
if [ -z "$changed" ]; then
  echo "No county's files changed since $prev."
  exit 0
fi
echo "Changed since $prev:"
echo
for county in $changed; do
  echo "- $(jq -r --arg c "$county" '.[$c].name // "County \($c), now removed"' ca/counties/index.json) (\`ca-$county.zip\`)"
done
echo
echo "Every other county's zip is the same as in $prev, with the same checksum in SHA256SUMS."
