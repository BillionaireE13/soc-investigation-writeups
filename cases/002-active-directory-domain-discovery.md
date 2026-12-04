# Case 002 — Suspicious Windows process ancestry and domain discovery

**Status:** Guided training exercise completed; reporting and escalation accepted by TryHackMe on December 4, 2026. Sanitized retrospective prepared with instructional and documentation assistance.

## Executive summary
A simulated server alert showed a burst of discovery commands under a privileged Windows account. An unusual process chain originating from a web server worker process supported concern about unauthorized command execution and possible server compromise.

## Five Ws
| Field | Assessment |
|---|---|
| Who | Windows local SYSTEM account; human attacker identity unknown |
| What | System, privilege, privileged-group and domain-controller discovery |
| When | Simulated alert timestamp reviewed; exact time omitted |
| Where | Training Windows Server 2012 R2 host with a hostname suggesting an Exchange server in a DMZ |
| Why | Suspicious web-worker-to-executable-to-command-interpreter ancestry, public-directory executable and elevated execution context |

## Evidence and reasoning
The observed process ancestry was IIS worker process (w3wp.exe) → suspicious executable in a public user directory → Windows command interpreter (cmd.exe). The commands enumerated local files, hostname, current privileges, Domain Admins membership and domain controllers. Individual discovery commands can be legitimate; their execution context made this combination highly suspicious.

The account NT AUTHORITY\SYSTEM is a local security principal, not an identified human attacker and not proof of domain administrator access. The executable name suggested a possible reverse shell, but no network session or binary analysis established this. The initial access method, credential theft, lateral movement and exfiltration were not confirmed.

## Disposition and response
Intermediate assessment: true-positive suspicious discovery; urgent L2 escalation recommended. The platform accepted the escalation workflow. Actual final severity selection was not independently verified.

Recommended next steps: coordinate containment with authorized responders, preserve process and network evidence, investigate IIS and endpoint telemetry, examine the suspicious binary safely, review authentication and domain activity, and assess business impact before recovery. No actual isolation, forensic acquisition or remediation is claimed.

## Lessons learned
A hostname identifies a device, an account identifies execution context, and parent processes show ancestry rather than separate sources. Discovery does not establish credential theft. Connect evidence before classifying the threat.

## Validation and limitations
Successful exercise validation and room completion were observed in user-provided screenshots. Raw endpoint telemetry and exact submitted comment were not independently retrieved. Challenge answers, flags and screenshots are omitted.
