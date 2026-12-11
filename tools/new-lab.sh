#!/usr/bin/env bash
# Start a lab write-up: creates the draft in training/ and a private notes file in .lab-notes/.
# usage: tools/new-lab.sh <slug> "<Title>" [YYYY-MM-DD]
# example: tools/new-lab.sh cysa-identity-access-management "Identity and Access Management"
set -euo pipefail
cd "$(dirname "$0")/.."

slug="${1:-}"; title="${2:-}"
[[ -n "$slug" && -n "$title" ]] || { echo 'usage: tools/new-lab.sh <slug> "<Title>" [YYYY-MM-DD]'; exit 1; }
[[ "$slug" =~ ^[a-z0-9-]+$ ]] || { echo "slug must be lowercase letters, digits, hyphens"; exit 1; }
day="${3:-$(TZ=America/New_York date +%Y-%m-%d)}"
pretty="$(TZ=America/New_York date -d "$day" '+%B %-d, %Y')"

out="training/$slug.md"; notes=".lab-notes/$slug.notes.md"
[[ ! -e "$out" ]] || { echo "$out already exists, not overwriting"; exit 1; }
mkdir -p .lab-notes

render() { python3 -I -c '
import sys
src, dst, title, date = sys.argv[1:5]
t = open(src, encoding="utf-8").read().replace("{{TITLE}}", title).replace("{{DATE}}", date)
open(dst, "w", encoding="utf-8").write(t)
' "$1" "$2" "$title" "$pretty"; }

render templates/lab-template.md "$out"
render templates/lab-notes.md "$notes"
echo "Created: $out (draft)"
echo "Created: $notes (private, not committed)"
