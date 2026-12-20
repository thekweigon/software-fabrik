#!/usr/bin/env bash
# Qualitäts-Gate: führt alle Prüfungen aus scripts/check.d/ in Namensreihenfolge aus.
#   scripts/check.sh            alle Stufen
#   scripts/check.sh 10 30      nur Stufen, deren Dateiname mit einem der Muster beginnt (z. B. 10-lint.sh)
#   scripts/check.sh --list     Stufen auflisten
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
shopt -s nullglob
checks=(scripts/check.d/*.sh)
if [ ${#checks[@]} -eq 0 ]; then
  echo "check.sh: keine Prüfungen konfiguriert (der Architekt legt sie in scripts/check.d/ an)."
  exit 0
fi
if [ "${1:-}" = "--list" ]; then
  for c in "${checks[@]}"; do basename "$c"; done
  exit 0
fi
selected=()
for c in "${checks[@]}"; do
  name=$(basename "$c")
  if [ $# -eq 0 ]; then selected+=("$c"); continue; fi
  for pattern in "$@"; do
    case "$name" in "$pattern"*) selected+=("$c"); break ;; esac
  done
done
if [ ${#selected[@]} -eq 0 ]; then
  echo "check.sh: keine Stufe passt zu: $*" >&2
  exit 2
fi
failed=()
for c in "${selected[@]}"; do
  echo "▶ $(basename "$c")"
  start=$SECONDS
  if bash "$c"; then echo "  ✅ ok ($((SECONDS - start)) s)"; else echo "  ❌ fehlgeschlagen ($((SECONDS - start)) s)"; failed+=("$(basename "$c")"); fi
done
if [ ${#failed[@]} -gt 0 ]; then
  echo "Qualitäts-Gate NICHT bestanden: ${failed[*]}" >&2
  exit 1
fi
if [ $# -eq 0 ]; then echo "Qualitäts-Gate bestanden."; else echo "Ausgewählte Stufen bestanden (kein vollständiger Lauf)."; fi
