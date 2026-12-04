# Case 001 — Post-delivery phishing investigation

**Status:** Guided training exercise completed; reporting and escalation accepted by TryHackMe on December 4, 2026. This is a sanitized retrospective prepared with instructional and documentation assistance, not an independent production investigation.

## Executive summary
A simulated email security alert identified a suspected software-vendor impersonation message delivered to an IT employee. The available evidence supported a phishing classification and escalation for deeper investigation.

## Five Ws
| Field | Assessment |
|---|---|
| Who | Claimed software-vendor support sender; IT management recipient |
| What | Suspicious pricing-related email containing a compressed archive |
| When | Simulated alert timestamp reviewed; exact time omitted to avoid reproducing the exercise |
| Where | Corporate email environment in the training SIEM |
| Why | Failed SPF and DKIM checks, urgency, unusual pricing claim and suspicious attachment |

## Evidence and reasoning
- Both sender authentication checks failed. This raises spoofing concerns but does not independently prove malicious intent.
- Urgent language and a pricing claim were consistent with social engineering.
- The archive attachment warranted further analysis; no URLs were listed in the alert.
- Combined indicators supported an intermediate true-positive phishing assessment. Attachment contents, recipient interaction and account compromise were not established.

## Response and handoff
The analyst reporting and L2 escalation workflow was accepted by the platform. Recommended follow-up: preserve message and headers, analyze the attachment in an approved environment, search for related deliveries, quarantine as authorized, and check endpoint and authentication telemetry for user interaction. Credential resets or endpoint isolation should follow evidence and organizational procedures. These follow-up actions were recommendations, not verified execution.

## Lessons learned
Differentiate the displayed sender from authenticated identity, and distinguish malicious delivery from confirmed compromise. A useful handoff includes evidence, uncertainty, business risk and requested action.

## Validation and limitations
Room completion and successful exercise validation were observed in user-provided screenshots. Raw logs, attachment hashes and submitted report text were not independently retrieved. Challenge answers, flags, screenshots and exact scenario identifiers are omitted.
