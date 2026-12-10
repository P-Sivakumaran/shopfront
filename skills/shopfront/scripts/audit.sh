#!/usr/bin/env bash
# Scorecard of every git repo directly inside a folder. Reads only; changes nothing.
# Usage: audit.sh <folder> [owner]
set -u
root=${1:?usage: audit.sh <folder> [owner]}
owner=${2:-}

printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' repo readme images broken badges unbacked license ci state
for dir in "$root"/*/; do
  dir=${dir%/}; name=$(basename "$dir")
  git -C "$dir" rev-parse --git-dir >/dev/null 2>&1 || continue
  remote=$(git -C "$dir" remote get-url origin 2>/dev/null || echo none)
  if [ -n "$owner" ] && [ "$remote" != none ] && ! grep -qi "[/:]$owner/" <<<"$remote"; then
    printf '%s\t-\t-\t-\t-\t-\t-\t-\tskip: owned by someone else\n' "$name"; continue
  fi
  readme="$dir/README.md"
  lines=0; imgs=0; broken=0; badges=0; unbacked=""
  if [ -f "$readme" ]; then
    lines=$(wc -l <"$readme" | tr -d ' ')
    imgs=$(grep -oE '!\[[^]]*\]\([^)]+\)|<img [^>]*src="[^"]+"' "$readme" | grep -vc 'shields.io' || true)
    badges=$(grep -oc 'img.shields.io' "$readme" || true)
    # Relative image and link targets that don't exist.
    while IFS= read -r p; do
      case $p in http*|\#*|mailto:*) continue;; esac
      [ -e "$dir/${p%%#*}" ] || broken=$((broken+1))
    done < <(grep -oE '\]\([^)]+\)|src="[^"]+"' "$readme" | sed -E 's/^\]\(//; s/\)$//; s/^src="//; s/"$//')
    grep -qi 'badge/licen' "$readme" && ! ls "$dir" | grep -qiE '^(licen[cs]e|copying)' && unbacked+="license "
    grep -qiE 'actions/workflows|badge\.svg' "$readme" && [ ! -d "$dir/.github/workflows" ] && unbacked+="ci "
  fi
  lic=$(ls "$dir" | grep -qiE '^(licen[cs]e|copying)' && echo yes || echo no)
  ci=$(find "$dir/.github/workflows" -maxdepth 1 -name "*.y*ml" 2>/dev/null | wc -l | tr -d ' ')
  branch=$(git -C "$dir" branch --show-current)
  dirty=$(git -C "$dir" status --porcelain | wc -l | tr -d ' ')
  state="$branch"; [ "$dirty" != 0 ] && state+=" +$dirty dirty"; [ "$remote" = none ] && state+=" no-remote"
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$name" "$lines" "$imgs" "$broken" "$badges" "${unbacked:--}" "$lic" "$ci" "$state"
done
