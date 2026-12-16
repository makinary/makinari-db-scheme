# Assistant pause / Records relations — shared Makinari

**Final status: 6/6 applied.** See the [repaired assistant trash rollout](#repaired-assistant-trash-rollout) below. The original five-file result and failed rehearsal are retained for audit.

Five of the six approved migrations committed atomically on 2026-12-12 at 00:10:35 UTC, against Makinari (`rnjgeloamtszdjplmqxy`). Used the canonical repository credentials over certificate-verified session-pooler TLS. No application, worker, business operation, or robot plan was executed by this rollout.

| Applied migration | SHA-256 of exact source recorded in history |
| --- | --- |
| `20261210020000_pause_interrupted_assistant_turn.sql` | `1754d8499b1bbc4f4e4dfa1b0981b777fe5c9a0d6eec8edace728453d66b3fc3` |
| `20261210021000_pause_stalled_assistant_recovery.sql` | `d55d88bc841b0ef6832ecba766fc96e059a7f2756fa3756542ce2f7d2e475ada` |
| `20261211220000_record_relation_cardinality.sql` | `5a3378a59d204834e7a40628e71d1578fcef2f4047221693c4965fac336ee089` |
| `20261211221000_record_relation_uuid_identity.sql` | `15aa1795f3711970b57e2a7b8b11de1906ef78eb5c9d7c12282ab1c304af3099` |
| `20261211222000_records_many_links_capability.sql` | `c686cc482fbfa74f051693b2a7ab295dc6bd18885d251881c8a39e3e2f502438` |

The initial six-file rehearsal stopped at `CREATE FUNCTION public.assistant_trash_record` with `permission denied to set parameter "request.jwt.claim.sub"`. Independent checks confirmed zero batch history rows, no new trash role/function, and the unchanged five-argument pause implementation after rollback. `20261211190000_assistant_record_trash.sql` (original API source SHA-256 `5fe49b187bc13d57e36b9f06fc05f9564033ef06a193d96f60805e28a2ac9f41`) was **not applied in that batch**. At that point the dependent assistant delete path was unavailable. Review a hosted-compatible actor/RLS design; no protected setting or database privilege was relaxed.

The remaining five were rehearsed with rollback, then installed with bounded lock/statement timeouts, predecessor checks and exact-source history in the same transaction. An independent database session verified all five names and source hashes at 00:10:54 UTC. `records_many_links_ready_v1()` returned true as `authenticated`, the history/probe RPCs were unavailable to `anon`, and both pause overloads, node inspection and interrupted-turn pause were executable by `service_role` but not browser roles. These are SQL checks, not an authenticated end-to-end Data API or application test. The old five-argument pause entry point was retained. The blocked function, role and ledger entry remained absent.

Offline: 19 pause, one trash, and 57 Records capability/UUID/admission cases passed. The local trash test did not model the hosted configuration-parameter restriction. No customer rows were modified or used as test data. No Git push or application deployment was performed.

## Repaired assistant trash rollout

After confirming the version, role and RPC were absent, the corrected, previously unapplied `20261211190000_assistant_record_trash.sql` was rehearsed with rollback and applied on shared Makinari at **2026-12-12 00:26:18 UTC**. Exact source SHA-256: `ca612852a0c5121437b1e1e3cb783299452655c5621982b75cc23ca30e1a1ae5`. Canonical and API files match. Independent catalog verification at **00:26:33 UTC** and a fresh certificate-verified DB connection at **00:26:36 UTC** confirmed the source, function body and privileges. All six versions are recorded; no other version was replayed.

The two-argument RPC derives identity from the live authenticated session, checks effective site access, ownership and delete permission, selects and locks a non-source record under RLS, invokes canonical reversible trash, and verifies its batch receipt. No JWT settings are set; the old actor-argument overload is absent. Anonymous/service roles cannot execute the function. Its dedicated owner has neither login, RLS bypass, superuser nor public-schema CREATE. An authenticated role without identity was denied before touching a record. No customer deletion or other business mutation was used as a production test.

Matching API code prepares a confirmation per record; a new signed-in Ask request executes the exact confirmation and the service client is never used for the record mutation. Roll out the matching API before relying on assistant trash; do not use the original three-argument API with this schema. Local disposable PostgreSQL exercised allowed and denied operations and rollback on an unconfirmed receipt. The focused SQL/tool and API tests passed (77 total), and API TypeScript passed. No application deployment, push or robot-plan execution was performed. A live signed-in end-to-end deletion was intentionally not tested.
