# CompTIA CySA+ Skill Lab — Container Hardening

**Completed:** December 9, 2026 | **Platform:** ACI Learning Skill Labs (CySA+ CS0-004) | **Format:** guided hands-on lab

Completion confirmed from the lab's own review page. This was guided training in an isolated lab environment, not professional incident response or a certification.

## What the lab covered
A reading on container security, then two hands-on exercises on a Linux workstation running Docker:
1. Deploy a container with three deliberate misconfigurations and exploit each from the inside.
2. Redeploy it hardened with CIS Docker Benchmark runtime controls and validate the result.

## Key concepts
- Containers share the host's kernel, so isolation depends on configuration. A weak setting can allow a container escape.
- The Docker daemon runs as root, so anything that can control it effectively has root on the host.
- Hardening one container does not fix daemon-level settings.

## Exercise 1 — the three misconfigurations
| Misconfiguration | Why it is dangerous |
|---|---|
| Host root file system mounted into the container | The container can read sensitive host files |
| Docker socket mounted into the container | The container can see and control the host's Docker, which is comparable to root on the host |
| Privileged mode | The container gets near-host-level power and can escape |

**Observed:** From a root shell inside the `misconfigured-lab` container, I read the host's password file through the mounted host file system. This showed that a broad volume mount exposes credential material that an attacker could try to crack offline. Hash values are not published here. I then stopped and removed the container.

## Exercise 2 — hardening and validation
I deployed a `hardened-lab` container with CIS-aligned runtime controls. Validation with `docker inspect` returned:

| Setting checked | Result | Meaning |
|---|---|---|
| `SecurityOpt` | `no-new-privileges` | The container cannot gain extra privileges |
| `HostConfig.Memory` | `268435456` (256 MB) | Resource use is capped |
| `HostConfig.Binds` | `[]` | No host folders are mounted |

The lab review records that the host file system and Docker socket were confirmed inaccessible from inside the hardened container. I then stopped and removed it. The lab also used Docker Bench for Security to compare results against CIS recommendations; its output was not captured for this write-up.

## Analysis
- Mounting the Docker socket and running privileged are the highest-impact settings because each can lead to control of the host.
- A broad host mount is easy to overlook, but it turns any container compromise into a data-exposure problem.
- Controls that limit privilege, mounts and resources reduce attack surface. They do not remove all risk. An attacker with code execution in a hardened container is constrained but not harmless.
- A benchmark scan before and after hardening gives an objective way to show improvement.

## Takeaways for security operations
Review container run options (mounts, privileges, socket access) as part of architecture reviews. Treat the Docker socket as a root-equivalent credential. Re-scan after every change.

## Development goals
Run Docker Bench against a real baseline and record the full results, harden the Docker daemon configuration, and add container-image scanning to the workflow.

No challenge answers, lab manual text or lab screenshots are published.
