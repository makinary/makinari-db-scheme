# Chat, Tasks and Robots read policies — applied

Applied only these migrations to shared Makinari (`rnjgeloamtszdjplmqxy`) at
**2026-11-26 19:50:51 UTC**, after explicit approval:

| Version | SHA-256 |
| --- | --- |
| `20261126195000` | `c342dd1392f1721aaa531d11a8713b1307e7e3bdf8a0b3f933c3aa7a874481cb` |
| `20261126195001` | `d3c85b5b28c3759ace11f88dc6b46ba8044c61102240f383e348875f12aeb17b` |

Canonical and market-fit copies match. Policies and exact-source history committed
atomically over certificate/hostname-verified TLS. Independent connection checks
confirmed each history entry exactly once and all five replacement policy hashes.
Each migration refuses its audited baseline drifting; acquisition locks have a
two-second timeout. No other active schema writer was observed before application.

Chat/Tasks use caller-scoped membership sets; Robots removes only redundant
capability checks from two SELECT policies. Ownership helpers, licenses, location,
procurement/internal-review restrictions and business rows are unchanged.

Rollback rehearsals completed. Authenticated post-commit reads verified restricted
and owner lists. Restricted tasks and instance ID digests match pre-change reads.
The old full conversation read timed out, so full production before/after Chat
ID equivalence was not established; local differential tests cover the rewrite.
The post-commit restricted Chat list with lead and latest-message joins took
151.363 ms in one SQL measurement. Earlier rehearsal latency varied substantially;
this is not a browser result, an SLA or a claim all timeouts are eliminated.

Local evidence: five new Chat/Tasks PostgreSQL tests, existing conversation-query
and task-data-hook tests (14 combined), and 21 Robots PostgreSQL tests passed.
Targeted ESLint passed. See market-fit's `CHAT_TASK_READ_PERFORMANCE.md` and
`ROBOTS_READ_PERFORMANCE.md` for exact scope and limitations.

No DML, new indexes, role/assignment changes, application deployment, Git publication
or unrelated migration was performed. Other screens remain outside this rollout.
Reversion requires separately reviewed forward migrations, not replaying history.