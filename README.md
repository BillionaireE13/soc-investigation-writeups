# SOC Investigation Write-ups

Structured investigations demonstrating alert triage, evidence analysis, incident response and clear technical communication.

**Status:** Two guided SOC investigations completed and platform-validated; independent investigations remain a development goal.

## Completed guided case studies

| Case | Skills | Status |
|---|---|---|
| [001 — Phishing email investigation](cases/001-phishing-email-investigation.md) | Email authentication, social engineering, triage | Completed with guidance |
| [002 — Active Directory domain discovery](cases/002-active-directory-domain-discovery.md) | Windows process ancestry, privileged activity, escalation | Completed with guidance |

[TryHackMe SOC L1 Alert Reporting milestone](training/soc-l1-alert-reporting.md) — 6 tasks completed, 80 points earned, December 4, 2026.

[TryHackMe SOC L1 Alert Triage](training/soc-l1-alert-triage.md) — 100% complete, 6 tasks and 3 validated triage exercises. Completion evidence reviewed December 4, 2026.

[CompTIA CySA+ Container Hardening lab](training/cysa-container-hardening.md) — guided hands-on lab: exploited three container misconfigurations, then hardened and validated with CIS Docker Benchmark controls. Completed December 9, 2026.

[CompTIA CySA+ Zero Trust Policy lab](training/cysa-zero-trust-policy.md) — guided hands-on lab: enforced least privilege and privileged-access audit controls in Active Directory, then validated with a posture report. Completed December 10, 2026.

## Case backlog
| Scenario | Evidence | Status |
|---|---|---|
| [Authentication burst](cases/authentication-burst.md) | Authentication logs | Planned |
| Independent phishing investigation | Sanitized headers and indicators | Planned |
| Suspicious PowerShell | Process and script logs | Planned |
| Privileged group change | Account and group audit events | Planned |
| Suspicious DNS activity | DNS logs and packet captures | Planned |

## Methodology
Scope → preserve evidence → timeline → hypotheses → validation → verdict → recommended response → lessons learned.

Use the [case report template](case-template.md) for each investigation. Include actual queries, evidence, severity rationale, alternative explanations and escalation decisions. Map MITRE ATT&CK only when observed behavior supports the technique. A detection does not automatically establish compromise.

Training write-ups follow a repeatable process: see [how I document labs](docs/lab-workflow.md).

Training platform content must comply with its publication rules. No confidential employer information or fabricated findings.
