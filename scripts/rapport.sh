#!/usr/bin/env bash
# rapport.sh — résume un dossier du dépôt
# Usage : ./scripts/rapport.sh <dossier>
set -euo pipefail
shopt -s nullglob
if [[ $# -ne 1 ]]; then
    echo "Usage : $0 <dossier>" >&2
    exit 2
fi
DOSSIER="$1"
SORTIE="${TMPDIR:-/tmp}/rapport-$(date +%F).txt"

cd -- "$DOSSIER" || exit 2
echo "Rapport du dossier $DOSSIER" > "$SORTIE"
for f in *.py; do
    echo "$f : $(wc -l < "$f") lignes" >> "$SORTIE"
done
if git rev-parse --is-inside-work-tree > /dev/null 2>&1 \
   && [[ -z "$(git status --porcelain)" ]]; then
    echo "Dépôt propre" >> "$SORTIE"
fi
cat "$SORTIE"
