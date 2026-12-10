# CompTIA CySA+ Skill Lab — Zero Trust Policy

**Completed:** December 10, 2026 | **Platform:** ACI Learning Skill Labs (CySA+ CS0-004) | **Format:** guided hands-on lab (Windows Active Directory)

Completion confirmed from the lab's own completion page. This was guided training in an isolated lab environment, not professional incident response or a certification.

## What the lab covered
Two hands-on exercises on a Windows domain controller (DC01) and a Windows 11 client, plus a reading exercise on control types, risks and vulnerability management:
1. **Exercise 1: Enforce least privilege and access controls.** Audit privileged groups, remove unneeded admin rights, restrict a service account with Group Policy, and verify as a normal user.
2. **Exercise 2: Privileged access management (PAM) and audit controls.** Turn on auditing for privileged activity, separate admin and monitoring accounts into their own OUs, and apply the audit settings with a GPO.

## Key concepts
- **Zero trust:** valid credentials alone do not grant broad access. Access is limited to what each account needs.
- **Least privilege:** people and services get only the permissions required, and no standing admin rights they do not use.
- **Privileged access management:** admin accounts are separate, tracked and audited.
- **Auditing:** Sensitive Privilege Use and Credential Validation events show who used elevated rights and who tried to authenticate.

## Exercise 1 — least privilege
**Observed on DC01:**
| Privileged group | Members |
|---|---|
| Domain Admins | 2 |
| Enterprise Admins | 1 |
| Schema Admins | 1 |
| Administrators | 3 |
| Backup Operators | 0 |
| Account Operators | 0 |

The standard `student` account was in both Domain Users and Domain Admins, which is more access than a normal user needs. I removed it from Domain Admins with `Remove-ADGroupMember`. A re-check showed Domain Admins containing only `Administrator`, and `student` in Domain Users only.

The lab then created the `ZeroTrust-AccessControls` GPO and a service account (`svc_app`) restricted from interactive logon. On the Windows 11 client I ran `gpupdate /force`, which completed for both Computer and User policy. `whoami /groups` as `acilabs\student` listed only ordinary groups (Everyone, Users, Authenticated Users and similar) with no Domain Admins or Administrators membership. The lab marked its first challenge question solved.

**Not captured:** the result of testing `svc_app` interactive logon, and the domain password-policy output from this exercise.

## Exercise 2 — PAM and audit controls
**Observed:** I enabled auditing for Sensitive Privilege Use and Credential Validation (success and failure) with `auditpol`, and both commands succeeded.

**Self-reported steps (not all were individually observed):** create the `Admin Accounts` and `Monitor Accounts` OUs, create admin user Lauren Parker (`adm_lparker`) in Domain Admins, create a service account `svc_monitor`, and build and link the `PAM-AuditControls` GPO to the Admin Accounts OU with the same two audit settings.

**Verification output on DC01:**
- `auditpol /get` showed Sensitive Privilege Use: Success and Failure, and Credential Validation: Success and Failure. Non Sensitive Privilege Use and Other Privilege Use Events showed No Auditing.
- `Get-ADUser` showed `adm_lparker` in Domain Admins only, and `svc_monitor` in no groups.

## Zero Trust Posture Summary
The lab ran a PowerShell script that checks the finished state. I read the report from the terminal:
| Section | Result |
|---|---|
| 1. Domain Admins audit | PASS. `adm_lparker` is a member of Domain Admins |
| 2. Account tiering | PASS. `adm_lparker` is enabled, its password expires, and it is in Domain Admins. PASS. `svc_monitor` is not in Domain Admins |
| 3. Audit policy | PASS. Sensitive Privilege Use and Credential Validation both audit Success and Failure |
| 4. GPO application | PASS. `PAM-AuditControls` exists and is enabled |
| 5. Domain password policy | Observed finding, no PASS or FAIL |

**Section 5 values:**
| Setting | Value | Report's note |
|---|---|---|
| Minimum password length | 7 | Below the 14-character baseline, flagged as a finding |
| Maximum password age | 42 days | Within the recommended range |
| Password history | 24 | Meets baseline |
| Complexity | Enabled | Requirements in place |

The script also printed an informational reminder to verify that `adm_lparker` is used only for administrative tasks.

## Analysis
- All four control sections passed, which shows that least privilege, account separation and audit logging were in place at the end of the lab.
- The weak point was password length. A 7-character minimum is well below the 14-character baseline the report used, so complexity alone does not make up for it. A realistic next step is to raise the minimum length through the domain password policy.
- `svc_monitor` has a password that never expires. That is common for service accounts but is a risk, because the password is rarely rotated. Long, random passwords and managed service accounts reduce that risk.
- Auditing only helps if someone reviews it. Events from privileged use and credential validation should flow into a SIEM with alerts, not just sit in the local log.
- A finding in Section 5 is accurate information about the environment. It is not a failed step.

## Takeaways for security operations
Audit who holds admin rights regularly and remove what is not needed. Keep admin, service and everyday accounts separate. Enforce access with Group Policy, then verify the result as an ordinary user. Treat weak domain-wide settings, such as a short minimum password length, as findings to remediate.

## Reading exercise
I completed the reading exercise on control types, risks and vulnerability management (self-reported).

## Development goals
Capture the full verification output for each task, test the service-account restriction directly, practice raising the password policy to the baseline, and forward the new audit events to a SIEM.

No challenge answers, lab manual text or lab screenshots are published.
