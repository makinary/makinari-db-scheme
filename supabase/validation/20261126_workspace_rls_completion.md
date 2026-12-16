# Remaining screen and Robots membership sets — applied

Applied to shared Makinari (`rnjgeloamtszdjplmqxy`) at **2026-11-26 20:08:58 UTC**
after explicit repair approval. Only these migrations and their exact-source history
entries committed in the same transaction:

| Version | Source SHA-256 |
| --- | --- |
| `20261126201000` | `0e87446700d740412046fbf2ee1db382c8a617e26082616d6971b598f657d357` |
| `20261126201001` | `eacf6a430246753c0e7b9463cc4eac0864a91d5110bdebec73cffe2039f3a0a1` |

Canonical and web copies match. Transport retained TLS certificate/hostname
verification. Audited fingerprints and two-second lock acquisition bounds were
retained; no other active schema writer was observed before application. Rolled-back
rehearsals preceded commit. Independent verification found one exact history entry
per migration and fourteen identical pre/post result digests across owner/restricted
screen reads and full asset-summary payloads.

The first change covers Content, Requirements, Segments, Deals and deal owners.
The second replaces per-row Robots SELECT ownership/capability work with actor-site
sets; explicit write checks, existing helpers and the invoker asset RPC are unchanged.
No business DML, role/assignment changes, indexes, application deployment or other
pending migration was performed. Future repairs must be forward-only.

Local evidence: thirteen remaining-screen and twenty Robots tests passed using
real socket-only PostgreSQL; targeted ESLint passed. The newer Robots fixture uses
the deployed seat function chain and tests late-renewal grant/reversal. Scope and
representative synthetic guards are documented in market-fit's
`docs/WORKSPACE_RLS_COMPLETION.md`; no full-schema/browser acceptance is claimed.

Anonymous Deals INSERT continues to deny with SQLSTATE `42501`. It may expose the
unchanged helper's EXECUTE-denial wording instead of row-policy-denial wording;
the test explicitly allows only that identified error difference, not other failures.

Single restricted SQL timings improved for all seven sampled reads, but owner
set-building sometimes costs more than the former direct owner check. Measurement
variation, actor-wide sets and residual asset authorization remain monitoring limits.
Chat's separate parent-lookup candidate was not included in this transaction.

## Chat follow-up — applied separately

Applied `20261126201002_bound_message_parent_lookup.sql` at **20:15:30 UTC** with
its exact-source history. SHA-256:
`5fec36b60a3613ebed08d89ef3a3e6ee51fd3d6169305695b61d699f7496b902`.
Independent verification confirmed exactly one matching history entry.
Independent authenticated reads also preserved all four baseline list/thread
payload digests; the restricted/owner inbox measured 110.652/275.492 ms in that run.

The initial message-only candidate timed out in rollback rehearsals and was not
committed. The final candidate bounds both conversation-to-lead and message-to-
conversation lookups under caller RLS. Two completed final production rehearsals
retained all four owner/restricted list/thread payload digests. Eight new real
PostgreSQL tests cover authorization equivalence, writes, revocation, bounded
indexed lookup work, complete lateral inbox and large multi-site sets.

The change trades actor-wide materialization for indexed per-message parent
probes. Full unfiltered message reads can be slower; it is not a universal report
optimization. No business DML, grants, role changes, new helper, application
deployment or Git publication was included. Browser verification remains open.