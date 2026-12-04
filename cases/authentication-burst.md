# Authentication burst investigation

Status: planned exercise, not a completed investigation.

Scenario: a fictional SIEM reports repeated failed authentication for a disposable lab account.

Collect actual Windows 4625/4624 events or equivalent Linux authentication logs. Compare account, source, timestamps, failure reason and subsequent successful logins. Evaluate ordinary user mistakes, misconfiguration and suspicious repeated attempts as competing hypotheses. Check account lockout and source context.

Evidence: pending. Timeline: pending. Verdict: pending. MITRE ATT&CK mapping: only assign T1110 if evidence supports brute-force behavior. Recommend appropriate escalation and controls based on findings, not assumptions.

Use the [case template](../case-template.md) to document completed analysis.
