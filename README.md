# SOC Investigation Write-ups

Structured investigations demonstrating alert triage, evidence analysis, incident response and clear technical communication.

**Status:** Case methodology and first scenario prepared; no completed investigations verified.

## Case backlog
| Scenario | Evidence | Status |
|---|---|---|
| [Authentication burst](cases/authentication-burst.md) | Authentication logs | Planned |
| Phishing email | Sanitized headers and indicators | Planned |
| Suspicious PowerShell | Process and script logs | Planned |
| Privileged group change | Account and group audit events | Planned |
| Suspicious DNS activity | DNS logs and packet captures | Planned |

## Methodology
Scope → preserve evidence → timeline → hypotheses → validation → verdict → recommended response → lessons learned.

Use the [case report template](case-template.md) for each investigation. Include actual queries, evidence, severity rationale, alternative explanations and escalation decisions. Map MITRE ATT&CK only when observed behavior supports the technique. A detection does not automatically establish compromise.

Training platform content must comply with its publication rules. No confidential employer information or fabricated findings.
