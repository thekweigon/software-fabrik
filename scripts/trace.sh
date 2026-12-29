#!/usr/bin/env bash
# Rückverfolgbarkeit: Hat jedes Akzeptanzkriterium (US-xxx/AK-n) mindestens einen Test?
# Exit 1, wenn einer Story mit Status "fertig" Tests fehlen.
set -uo pipefail
cd "$(dirname "$0")/.."
shopt -s nullglob
test_files=$(git ls-files 2>/dev/null | grep -Ei '(^|/)(tests?|e2e|__tests__)/|\.(test|spec)\.|_test\.|test_' || true)
gaps_done=0
printf "%-8s %-10s %-6s %s\n" STORY STATUS AKs "OHNE TEST"
for f in docs/stories/US-*.md; do
  id=$(basename "$f" .md | grep -oE '^US-[0-9]+')
  status=$(grep -m1 -E '^status:' "$f" | awk '{print $2}')
  aks=$(grep -oE '\*\*AK-[0-9]+' "$f" | tr -d '*' | sort -u)
  missing=()
  for ak in $aks; do
    if [ -z "$test_files" ] || ! grep -qE "$id/$ak([^0-9]|\$)" $test_files 2>/dev/null; then missing+=("$ak"); fi
  done
  n=$(echo "$aks" | grep -c . || true)
  printf "%-8s %-10s %-6s %s\n" "$id" "$status" "$n" "${missing[*]:--}"
  if { [ "$status" = "fertig" ] || [ "$status" = "released" ]; } && [ ${#missing[@]} -gt 0 ]; then gaps_done=1; fi
done
if [ $gaps_done -eq 1 ]; then echo "Fehler: Stories mit Status 'fertig' haben ungetestete Akzeptanzkriterien." >&2; exit 1; fi
