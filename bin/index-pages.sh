#!/bin/sh
# Gives every folder under docs/ an index.md, so no address on usegis.org/data is a 404. A folder that has none gets
# a list of its pages, each by its first heading, titled by what the headings share ("Washoe County, Nevada" and
# "Carson City, Nevada" give "Nevada"). An index.md that's already there is never touched.
# Usage: bin/index-pages.sh            writes the missing pages
#        bin/index-pages.sh --check    lists the folders missing one, and fails if there are any (for CI)
set -eu
cd "$(dirname "$0")/.."
check=${1:-}
missing=0

heading() { sed -n 's/^# //p' "$1" | head -1; }

for dir in $(find docs -type d ! -path 'docs/_*' | sort); do
  [ -f "$dir/index.md" ] && continue
  missing=$((missing + 1))
  if [ "$check" = "--check" ]; then
    echo "No index.md in $dir"
    continue
  fi
  up=$(echo "$dir" | sed 's|[^/]*|..|g; s|^\.\.||; s|^/||')
  up=${up:+$up/}
  title=$(for page in "$dir"/*.md; do [ -f "$page" ] && heading "$page"; done | sed -n 's/.*, //p' | sort -u)
  [ "$(echo "$title" | grep -c .)" -eq 1 ] || title=$(basename "$dir")
  {
    echo "# $title"
    echo
    for page in "$dir"/*.md; do
      [ -f "$page" ] && [ "$(basename "$page")" != index.md ] && echo "- [$(heading "$page")]($(basename "$page"))"
    done
    for sub in "$dir"/*/; do
      [ -d "$sub" ] && echo "- [$(basename "$sub")]($(basename "$sub")/index.md)"
    done
    echo
    echo "---"
    echo
    echo "[Home](${up}index.md) · [Privacy](${up}privacy.md)"
  } > "$dir/index.md"
  echo "Wrote $dir/index.md"
done

if [ "$check" = "--check" ] && [ "$missing" -gt 0 ]; then
  echo "Run bin/index-pages.sh to write them, then commit them." >&2
  exit 1
fi
