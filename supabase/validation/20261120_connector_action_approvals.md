# Connector action approvals — applied

Only `20261120020000_connector_action_approvals.sql` was applied to Makinari
(`rnjgeloamtszdjplmqxy`) using the canonical repository credentials over TLS.
The DDL and exact-source migration history entry committed together. PostgREST
schema reload was requested. Separate sessions at 2026-11-20 03:13:33 UTC
confirmed the recorded source hash, RLS with no read policies, the enabled
transition guard, private table grants and the service-only request, decision
and completion RPCs. The queue contained zero rows. No provider action,
project binding, approval decision or deployment was performed.

Prerequisites include `connector_effective_site_access`, the existing
conversation/agent tables and PostgreSQL 15+ (null-safe unique key). There is
no backfill or change to existing grants, policies or messages.

The private `connector_action_approvals` table holds exact review snapshots.
There are no browser table grants, browser RPC grants or read policies. Service
table access is SELECT-only. Before any service read, the API must authenticate
the workspace manager and verify current site and screen access. On reads,
present a pending request past `expires_at` as expired. The decide RPC also
materializes expiration on an attempted decision.

Proposal origins are trusted server inputs, not client-supplied identifiers.
Non-null conversation IDs must match both site and active agent; a null ID is
for a verified interactive host. A retry with the same site, agent, conversation
and key returns the original record, including a consumed one. A different
snapshot with that key is rejected. Keys should identify a logical tool call,
not a new random value per network retry.

A verified manager approves/rejects in **their own name**. An approval claim
changes pending directly to executing; only the winning caller may dispatch,
after current connector, policy, grant, scope and revision checks. No RPC
reopens executing, failed, or rejected records. If dispatch or outcome
persistence is interrupted, do not retry the provider from this approval:
an executing record can mean the provider outcome is unknown. Reconcile
privately. No provider response or error is written into the approval record.

Local verification from the market-fit mirror:

```sh
npm test -- --runInBand __tests__/connectors/connector-approval-postgres.test.ts
```

The suite compares all three SQL sources and exercises broad default ACLs,
direct DML denial, immutable scope/arguments, concurrent duplicate proposals
and decisions, manager authority, expiry, actor attribution and completion in
a temporary socket-only PostgreSQL cluster. No provider or remote DB is used.

## Queue admission and revalidation

At most 50 unexpired pending requests per site and five per non-null conversation
can be admitted at once. The interactive null-conversation origin shares the site
cap. The RPC serializes requests for the same site under a transaction advisory
lock and requires READ COMMITTED, so a waiter counts the preceding committed
insert. Idempotent replays return the prior row even at capacity. Conflicting
replays still raise `23505`; new proposals over quota raise `54000`. Decisions
and expiry free capacity without resetting or deleting historical rows.

The targeted Jest suite passed **10/10** on disposable PostgreSQL 17. The cap
tests race distinct keys for the last available slot, cover expiry and other-site
isolation, and verify the `54000` response. The canonical, market-fit and API
SQL files all hash to SHA-256
`25f4a79fe0d32bceff9094dce435e98c39f7656f779780095f77d400fda09d8a`.
