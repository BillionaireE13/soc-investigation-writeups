#!/usr/bin/env bash
# Add a finished lab to the README index, right after the last CySA+ lab line.
# usage: tools/index-lab.sh training/<file>.md "<one-sentence summary ending in a period>"
set -euo pipefail
cd "$(dirname "$0")/.."
f="${1:-}"; summary="${2:-}"
[[ -f "$f" && -n "$summary" ]] || { echo 'usage: tools/index-lab.sh training/<file>.md "<summary>"'; exit 1; }
grep -qF "($f)" README.md && { echo "already in README"; exit 1; }
title="$(sed -nE '1s/^# CompTIA CySA\+ Skill Lab — (.*)$/\1/p' "$f")"
date="$(sed -nE 's/^\*\*Completed:\*\* ([A-Za-z]+ [0-9]+, [0-9]{4}) \|.*/\1/p' "$f" | head -1)"
[[ -n "$title" && -n "$date" ]] || { echo "could not read title or date from $f"; exit 1; }
line="[CompTIA CySA+ $title lab]($f) — $summary Completed $date."
python3 -I -c '
import sys
line = sys.argv[1]
lines = open("README.md", encoding="utf-8").read().split("\n")
idx = max(i for i, l in enumerate(lines) if l.startswith("[CompTIA CySA+"))
lines[idx+1:idx+1] = ["", line]
open("README.md", "w", encoding="utf-8").write("\n".join(lines))
' "$line"
echo "Added: $line"
