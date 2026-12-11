# How I document training labs

Every guided lab gets the same write-up so the evidence is consistent and honest about what I observed versus what I only did.

```mermaid
flowchart LR
  A[Start lab] --> B[tools/new-lab.sh<br/>draft + private notes]
  B --> C[Do exercise<br/>log output as I go]
  C --> D{More exercises?}
  D -- yes --> C
  D -- no --> E[Fill the draft<br/>from the notes]
  E --> F[tools/check-lab.sh]
  F -- FAIL --> E
  F -- PASS --> G[tools/index-lab.sh<br/>add to README]
  G --> H[Commit and push]
```

## Steps
1. **Start.** `tools/new-lab.sh <slug> "<Title>"` creates `training/<slug>.md` from `templates/lab-template.md` and a private notes file in `.lab-notes/` (gitignored).
2. **Capture as I go.** After each exercise I log the exact commands and the real output, tagged `OBSERVED` or `SELF`. Gaps are written down as gaps.
3. **Write.** Fill the draft from the notes: concepts in my own words, observed values in tables, analysis, takeaways.
4. **Check.** `tools/check-lab.sh training/<slug>.md` blocks publishing if sections are missing, placeholders remain, screenshots are embedded, credentials or employer details appear, or text looks pasted.
5. **Index.** `tools/index-lab.sh training/<slug>.md "<one-sentence summary>"` adds the lab to the README list.
6. **Publish.** Commit with `Add CySA+ <Title> guided lab write-up`.

## Rules
- Publish only what I observed or clearly label what I self-report.
- No challenge answers, lab manual text or lab screenshots.
- No credentials, real data or employer information.
- Findings in a report are findings, not failed steps.
