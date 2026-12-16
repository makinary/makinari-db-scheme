# Robots Ask provider-direct policy and receipts — Makinari

**Scope:** schema only on the explicitly approved shared project `rnjgeloamtszdjplmqxy`, PostgreSQL 17.6. No approval to deploy applications, enroll existing connections, execute provider tools or publish Git changes was implied.

**Applied together:** November 23, 2026, **05:52:48.694993 UTC**. **Independent read-only verification:** **05:52:57 UTC**. Both managers' policy reads returned `attested: false, enabled: false`. No connection was enrolled.

| Reviewed canonical migration, in execution order | SHA-256 |
| --- | --- |
| [20261123010000 — direct policy](../migrations/20261123010000_connector_provider_direct.sql) | `8ab8813a8a0097bf93a16a39a14bd048520ad8d00caa1ab230f50c198ff81801` |
| [20261123020000 — direct receipts](../migrations/20261123020000_connector_direct_receipts.sql) | `db57181efe0aff2b689e259eb0251e0cd2bd689fd79011c84e711e231d05ec8b` |

## Target and rehearsal

- The canonical checkout, session-pooler identity and Supabase project listing identified **Makinari**, not a separate staging environment. The repository's ignored PostgreSQL credentials were used with `sslmode=verify-full`, the Supabase CA and TLS 1.3. No password, connection string, token, user identifier or report content is included in this record.
- Before writing: 150 migration records, two connectors, two policies, one legacy catalogue opt-in and two historical receipts. Both target versions were absent. Six exact-source prerequisite hashes and the installed provenance, manager-lock and legacy visibility routine bodies matched. The older CLI-split history entries were not rewritten. The unrelated `20261121012000` default was excluded.
- The first rehearsal failed: the hosted migration owner cannot install `request.jwt.claims` as a persistent function `SET` option. The entire transaction rolled back. The still-unapplied receipt candidate was changed to use supported transaction-local settings with restoration on success and statement rollback on error. No role grants or parameter permissions were widened. Repository mirrors were synchronized and the RLS/restoration tests repeated. The corrected exact-source rehearsal rolled back successfully at **05:51:25 UTC** on November 23.

## What the repairs protect

- Direct proof or consent changes use their own revision. A manager must match **both** current revisions. Changes to direct authority invalidate earlier direct descriptors and receipts without invalidating an unrelated legacy report.
- Duplicate HTTP submissions have one workflow starter. A different payload with the same key conflicts. An opaque action-ID tombstone survives deletion of its log and parent. A recorded admission is **not** evidence that the workflow started: a crash between the two operations requires reconciliation, not an automatic retry.
- A superseded turn does not become current if a newer log is deleted. Dispatch and receipt storage require the exact server-selected prompt agent, current connection/proof/policy, and parent visibility under the `authenticated` role. They use a private empty write gate; the service role cannot read claims or receipts. A denied parent read rolls back the tentative mutation. Only an identical receipt acknowledgment is retryable, not the provider operation.
- The two-account API regression exercises both a simulated HTTP 403 and a structured downstream 403. Neither switches from the selected account to its more privileged sibling. A local exclusion or a revoked enrollment makes no provider request. These are offline contract tests, **not** genuine provider outcomes.

## Evidence after commit

- One bounded transaction, serialized with the canonical deployment and history locks, applied the reviewed files in the order above, recorded each complete canonical source once, and notified PostgREST to reload. No blanket push, history repair, unrelated migration, bootstrap replay or customer backfill was run. All three repository copies match the installed hashes. The history count went from 150 to 152.
- A fresh PostgreSQL connection checked the installed bodies of all 22 candidate routines, RLS and effective grants, valid constraints/indexes, the trigger order on the zero-row write gate, the turn/provenance triggers and the low-privilege legacy reader. Neither new private schema data nor historical reports appeared in Realtime. Anonymous/authenticated roles cannot execute the six service RPCs; an authenticated connection without an identity listed no receipts. Both existing accounts remained unattested and inactive for direct use in the actual manager RPC. A separate Supabase metadata read corroborated the history and inventory.
- Both connectors, both policy rows (including one legacy catalogue opt-in), and the identity/expiry/revision metadata of both historical receipts were preserved. Zero resources, proofs, enrollments, direct grants in use, dispatch claims or new direct receipts. Direct revisions and policy events were empty. No provider or application request was sent during verification.
- The [RLS enabled without policy](https://supabase.com/docs/guides/database/database-linter?lint=0008_rls_enabled_no_policy) notice is expected on the new private journals, operator tables and empty gate. Do not add browser policies to silence it. Project-wide findings outside this release were not changed.

| Final offline checks | Passed |
| --- | ---: |
| API connector suites | 1,096 |
| Assistant runtime and workflow suites (including keyed HTTP admission and workflow bundling) | 963 + 300 |
| Web connectors and Ask submission suites | 198 + 121 |
| Connector integration suites on disposable PostgreSQL 17.11 | 193 |
| Canonical bootstrap validator regressions | 9 |

TypeScript passed in both application repositories. The unchanged QA bootstrap passed static validation (226 files / 80 canonical upgrades); this is not evidence of a fresh install or live E2E. No application deployment, Git commit or push was performed.

## Activation is a separate release

Keep enrollment empty until the matching API, worker and web builds are deployed together, historic writers are drained, and separately approved disposable accounts pass real Ask testing. Verify `all`, `selected`, a real provider 403 without fallback, a permitted side effect, revocation between describe and call, replay protection, and loss of receipt access after revocation. Confirm deployed parent RLS policies and their dependencies do not require claims, MFA/session state or request headers beyond the verified actor identity. Never substitute a service-role key or the shared installation's administrative PAT for an isolated KPI data source.