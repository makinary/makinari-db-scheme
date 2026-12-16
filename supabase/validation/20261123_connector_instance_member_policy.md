# Private Instance access follows the member's saved policy

**Applied to shared Makinari (`rnjgeloamtszdjplmqxy`), November 23, 2026, 09:15:35 UTC.** Only migration `20261123110000` was applied, in one transaction with its history entry and a PostgREST cache reload notification. An independent read confirmed the recorded SHA-256 `6fac15ee3166ab7452c075f02d1e0b46952f666934c2823b2f591a14b0f36e9b`, both enabled triggers and service-only RPC privileges. Before and after: two connectors, two policies, zero eligible generic bindings. No application deploy, enrollment or provider call. Do not replay this migration.

`20261123110000_connector_instance_member_policy.sql` in `supabase/migrations/` and `supabase/tests/` is mirrored byte for byte to `API` and `market-fit`. Never run the test probe against shared data.

## Decision

An independently proven account needs no separate Ask enrollment for a new trusted private Instance turn. Effective member view/use (including workspace inheritance unless overridden), assistant host, and all or exact selected tools are required. The prompt agent is pinned for provenance, not a second grantee. The existing site-bound proof, provider transport identity, account health, restricted screens, instance ownership and actor checks still apply. This does not authorize generic SQL, shared-project access, credential discovery, unsafe provider capabilities or autonomous dispatch.

Only the latest `direct_policy_events.enabled` for this connector identifies an explicit block. A missing enrollment is **not** a block; the direct revision is not evidence of intent. Disable-before-proof survives ordinary policy saves, account reactivation and proof replacement until explicit manager restore. No historical event or enrollment is synthesized. The old onboarding and manager CAS writers remain supported.

The existing RPCs still bind the exact attestation, connector/policy/direct revisions, credential fingerprint, requester, instance, agent, trusted action, tool, schema and version. New claims check the turn head's MVCC snapshot against authority changes. Pre-cutover turns and receipts still need their original enrollment and epochs. Result RLS, expiry, replay protection and non-direct receipt authorization are unchanged.

## Status and UI

- The service-only `connector_instance_policy_status(p_site_id,p_actor_id,p_connector_id)` requires manager authority and returns the old Ask status plus `authorization_mode: "member_policy"` and `explicitly_disabled: boolean`. Never project `bound_supabase_ref` into the browser.
- `enabled` means a current verified binding with no explicit block, **not** a particular tool or member's permission. Account health, host and tool settings must also be considered when presenting availability. `attested: false` does not prove a deliberate disable. Old status functions keep their strict DTO shapes and report the effective enabled flag, so an older UI cannot report Off while the account is admitted.
- No enrollment toggle or enable mutation for an unblocked account. Ordinary host, scope and sharing edits preserve explicit blocks. For deliberate block/restore, retain the existing manager CAS with observed ordinary and direct revisions. An absent marker on an older server does not establish member-policy support.
- Service-only `connector_instance_explicitly_disabled(p_site_id,p_actor_id,p_instance_id,p_agent_id,p_connector_id)` is a veto. It fails closed for unknown/inactive actors, hidden/disabled accounts and unusable local policies. A literal false does **not** prove provider tenancy, the requested action, data scope or destination. It cannot substitute for exact admission.

## Verification

From `market-fit` with adjacent checkouts and disposable PostgreSQL 17 binaries:

```sh
REQUIRE_REAL_POSTGRES=1 npm test -- --config jest.connector-onboarding.config.cjs \
  --testMatch '**/instance-member-policy-postgres.test.ts' --runInBand
```

Each migration mirror is independently applied and each probe obtains the exact claim tuple from database discovery. No remote provider outcome is claimed. Before any separately approved rollout, review eligible proofs, existing policies and opt-outs: a proven account may become available despite having no enrollment. Account for the new partial index and brief DDL locks; reschedule on contention. The disposable rehearsal did not backfill production data or deploy application code.

Local evidence: PostgreSQL 17.11, socket-only. The new suite passed all 8 tests, and the combined direct-policy, member-authority, receipts, stale-turn, onboarding and retired-report regression run passed all 76 tests across 8 suites. Historical suites exercise their original migration stages.
