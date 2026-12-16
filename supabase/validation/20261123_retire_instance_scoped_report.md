# Internal scoped Instance Ask report — retired on shared Makinari

Applied only [`20261123090000_retire_instance_scoped_report.sql`](../migrations/20261123090000_retire_instance_scoped_report.sql) to Makinari (`rnjgeloamtszdjplmqxy`) on November 23, 2026 at **08:19:09 UTC**. A fresh read-only TLS session verified the exact-source history and installed gates at **08:19:10 UTC**. Independent Supabase metadata confirmed one canonical entry and no service execution permission on the retired report-source RPC.

API `c2d2e122` served the production alias (deployment `dpl_F8ShvhXhpMsZCitGMRBtoLH9YB9n`); the web release `42c694812` was Ready. The initial drain check stopped on an active turn. Production Workflow metadata identified only a new-release Ask worker, with no old Ask runs running or pending. The final locked checks excluded pre-cutover active turns, outstanding scoped claims and prepared transactions. Rehearsal rolled back at **08:18:56 UTC**. A separate preflight preceded the single commit; history advanced from 156 to 157. Two connections, two policies and two historical receipts were preserved. No grant, dispatch or provider query was performed. Do not replay this migration.

## What changes at commit

| Surface | Result |
| --- | --- |
| Scoped status, report source discovery, claim, store (including same-claim store retries) and internal scoped write RPC | Signatures remain; EXECUTE withdrawn from application roles. Older binaries must handle unavailable/permission denied as terminal, never fall back to a different tool or account. |
| Direct inserts into the RPC gate | Scoped columns no longer granted. A `BEFORE INSERT` guard sorts before `a_apply`, `b_report_sources` and `z_authorize`. An unattested or mixed scoped/generic request cannot query admission, write the journal or signal success, even with stale column grants. No provider slug blacklist. |
| Journal and scoped head tracking | A private `NOT VALID` check requires an attestation on every new/updated claim, including direct SQL; the existing authority-kind check still applies. Historical rows may lack one: do **not** validate this constraint against them, purge them, or manufacture attestations. The scoped log trigger remains attached but its function immediately returns; no scan, cleanup or DDL on `public.instance_logs`. |
| Existing results | No rows rewritten or removed. Owner read/list continue under actual parent RLS, original authority kind, current member/policy/credential and source/grant checks, TTL and existing retention. A revoked grant still invalidates its result. A finished receipt is opened by its existing ID, not by rerunning its store RPC. |
| Everything else | No change to generic discovery/dispatch, proof checks, OAuth onboarding intent, member authority, connections, policies, native reports, or legacy result APIs. In particular, do not relax `direct_attestations` or `direct_bindings`: an unbound management credential is not a verified external business resource; a shared database is not an isolated customer project. |

## Cutover gates (requires separate approval)

1. Verify target and deployment history against the exact canonical predecessors through `20261123080000`. Check all three copies of the candidate (SHA-256 `9a8667dc34e4aad5fdbef9f459fb8cdd19140c5d825222e3709c2d2471da6515`). Check target function definitions, owners, ACLs including inherited/custom roles, trigger order/enabled state, journal constraints, and table privileges for drift. Stop on unexpected writers or alternate paths. Do not run `db push` over pending migrations.
2. First roll out report-free API, workers, tools/skills and web clients, while the old DB contract still exists. Old private report references must be terminally unsupported, never converted to native report or generic execution. Verify the application can still open historical receipts. Quiesce legacy report ingress, consumers, leases, retries and cached workers. Allow already-dispatched work to finish storing under the original checks. A database fence cannot cancel a provider request already sent.
3. Under an approved bounded, read-only inspection, check for active workers/turns and DB transactions (including idle-in-transaction and prepared transactions). Check for recent outstanding **scoped** claims separately from generic traffic. Example, aggregate only:

   ```sql
   SELECT count(*) AS pending_in_storage_window
   FROM connector_result_private.direct_claims
   WHERE data_scope IS NOT NULL AND consumed_at IS NULL
     AND claimed_at > statement_timestamp() - interval '1 hour';
   ```

   Zero is necessary for a clean drain but does not prove no caller is between discovery and reservation. Correlate with fleet state and queues; do not log prompts, arguments, report bodies or credentials. If active or uncertain, defer. After the one-hour claim storage window, an unfinished old reservation remains evidence, not authority to retry. Handle lost deliveries explicitly; never replay provider work. Record metadata-only baselines of connection/policy revisions, enrollments, grants, claims and receipts, allowing for normal independent writes/expiry.
4. Rehearse against a disposable fixture/clone. Only with explicit target approval, use the canonical single migration and normal serialized, bounded migration/history transaction (one transaction owner; not nested `BEGIN`/`COMMIT`). No customer-table locks are requested. The private gate trigger DDL serializes with gate writers, and adding the journal check briefly needs an exclusive journal lock. `NOT VALID` avoids a scan, not the lock. On lock timeout or drift, roll back, confirm nothing persisted, and reschedule; never terminate customer transactions to force it through. Allow PostgREST to refresh its schema cache under the approved deployment procedure.
5. Verify in a fresh read-only session: one matching migration/history hash, prior read predicates unchanged, new check present and unvalidated, scoped RPC/column privileges absent for app roles, first gate trigger enabled before `a_apply`, no-op scoped head function and unchanged generic head/provenance triggers. Compare baselines without exporting payloads; verify new runtime advertises no internal report. Monitor 42501s from old workers, old store failures, unexpected new scoped claims, generic receipt and authorization regressions. No operator test should execute a live provider action as part of this migration.

## Rollback and local evidence

Before commit, transaction rollback restores the old contract. After commit, **keep the DB fence** on application rollback; use a compatible report-free release. Do not restore old grants alone, roll back the whole schema, edit history, unfreeze turn heads in isolation, or reconstruct failed deliveries. Re-enablement is a separate approved design and later forward migration: require fresh post-enable turns (frozen heads are stale), prevent old reservations from becoming consumable, and review the joint gate, journal, authority, trigger and app changes under concurrency before enabling discovery.

From the sibling `market-fit` checkout with the other two checkouts present and PostgreSQL 17 binaries available (set `SECURITY_TEST_PG_BIN` if needed):

```sh
REQUIRE_REAL_POSTGRES=1 npm test -- --config jest.connector-onboarding.config.cjs \
  --testMatch '**/retire-instance-scoped-report-postgres.test.ts' --runInBand
```

This starts a disposable Unix-socket-only cluster, installs the real prerequisite migrations on synthetic tables, and seeds a consumed platform claim, an outstanding reservation, and an independent generic provider enrollment. The Jest suite checks mirrors, contention rollback, stale RPC and raw gate/journal denials, historical owner/parent/grant checks, untouched connection/policy rows, frozen scoped heads and an actual new generic member claim/store/read cycle. The [mirrored SQL probe](../tests/20261123090000_retire_instance_scoped_report.sql) deliberately simulates stale column grants inside a rolled-back transaction: **fixture only**, never run it on a customer DB.

Local result: **83/83 tests passed in eight suites** on disposable PostgreSQL 17.11 (the retirement suite plus the original scoped read, report source, OAuth onboarding, member authority, provider policy, receipt and turn-fence suites). The original suites exercise their respective historical migration stages; the retirement suite exercises the populated post-cutover state.
