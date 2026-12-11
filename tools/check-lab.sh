#!/usr/bin/env bash
# Pre-publish check for a training write-up. Exit 1 if anything blocks publishing.
# usage: tools/check-lab.sh training/<file>.md
set -uo pipefail
f="${1:-}"; [[ -f "$f" ]] || { echo "usage: tools/check-lab.sh training/<file>.md"; exit 1; }
fail=0; warn=0
bad()  { echo "FAIL  $*"; fail=1; }
note() { echo "WARN  $*"; warn=1; }
ok()   { echo "ok    $*"; }

# 1. required structure
for h in "## What the lab covered" "## Key concepts" "## Analysis" "## Takeaways for security operations" "## Development goals"; do
  grep -qF "$h" "$f" && ok "section: $h" || bad "missing section: $h"
done
grep -qE '^## Exercise [0-9]+' "$f" && ok "has exercise section(s)" || bad "no '## Exercise N' section"
grep -qF "No challenge answers, lab manual text or lab screenshots are published." "$f" && ok "publication line present" || bad "missing closing publication line"
grep -qE '^\*\*Completed:\*\* [A-Z][a-z]+ [0-9]{1,2}, [0-9]{4}' "$f" && ok "completed date" || bad "missing or malformed **Completed:** date"

# 2. unfinished template text
if grep -nE '\{\{|TODO|TBD|PENDING|XXX|^\*\*Observed:\*\*\s*$|^\*\*Self-reported:\*\*\s*$|^\*\*Not captured:\*\*\s*$|^\| \.\.\. \|' "$f"; then bad "unfinished placeholders above"; else ok "no placeholders left"; fi
grep -qF "One or two sentences on the scenario" "$f" && bad "template instruction text still present"

# 3. publishing rules: no screenshots, no secrets, no employer data
grep -nE '!\[[^]]*\]\(' "$f" && bad "embedded image (lab screenshots are not published)"
grep -niE '(password|passwd|pwd|secret|token|api[_-]?key)[[:space:]]*[:=][[:space:]]*[^[:space:]]+' "$f" && bad "possible credential above"
grep -nE 'ghp_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY' "$f" && bad "token or key pattern above"
grep -niE 'SHOA|Suburban Hematology|Prime Care|Gwinnett|Loganville|Sturdivant Legacy' "$f" && bad "employer or personal detail above"
grep -nE '\b([0-9]{1,3}\.){3}[0-9]{1,3}\b' "$f" && note "IP address above: fine for a lab host, remove if it is real"
grep -niE 'answer( is|:)|the correct (answer|option)' "$f" && note "looks like a challenge answer? remove it"

# 4. copied manual text heuristic: very long paragraphs are usually pasted
awk 'length($0)>700{printf "WARN  line %d is %d chars: pasted manual text?\n",NR,length($0); w=1} END{exit 0}' "$f"

# 5. honesty markers
grep -qE '^\*\*Not captured' "$f" || grep -q 'Not captured' "$f" && ok "states what was not captured" || note "no 'Not captured' statement"

echo
if (( fail )); then echo "RESULT: BLOCKED, fix the FAIL lines"; exit 1
elif (( warn )); then echo "RESULT: OK with warnings, read the WARN lines"; exit 0
else echo "RESULT: PASS"; fi
