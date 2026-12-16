# Selected Finder identity and reservation recovery

`20261119220000_finder_selected_identity_and_recovery.sql` is forward-only and
requires the previously installed membership, checkpoint and dispatch migrations.
The copies in the canonical schema, Workflows, API and web repositories are one
migration, not independent changes to apply repeatedly. Applied to Makinari
(`rnjgeloamtszdjplmqxy`) on November 19, 2026 at **22:40:09 UTC**. The rollout
checked for active executions and unsettled reservations under the dispatch lock.
Independent verification confirmed exact-source history, the identity trigger,
the valid identity index, and service-only access to the ACK recovery RPC.
Fresh-install bootstrap packaging and compatible worker deployment are separate.

- Existing numeric person identities, leads, selected members, reservations and
  historical counters are not backfilled or relinked. The additional person key
  stores only noncanonical selected provider IDs and is mutually exclusive with
  the existing BIGINT key. Each key is compared exactly, not by display name.
- New service-role-only definer functions use empty search paths, ownership
  checks, row locks and narrow writes. The confirmation trigger also guards
  the old worker ACK signature. No client roles receive mutation access.
- An exact receipt can be recovered without rerunning enrichment. The separate
  zero-work settlement checks reservation/workflow/run and pristine progress;
  normal candidate quotas and cooldowns still apply.

## Read-only re-verification

Supabase confirmed a single history entry for `20261119220000` with the exact
canonical source (MD5 `f1530e1ff608f9661069b768cf3f375a`), the enabled identity
trigger, the valid unique identity index, both validated constraints, and all
four new worker RPCs executable by `service_role` but not by `anon` or
`authenticated`. The local `psql` recheck could not reach the configured host;
these re-verification results came from the linked Supabase project. No migration
was rerun and no production data was changed during this check.

Use the offline Workflows Jest suite `tests/icp-selected-people-sql.test.ts` for
regression checks, including key collisions, conflicting receipts, rollback, and
site reuse after preflight rejection. For the separately authorized application
rollout, keep the Finder search guard active, drain old paid work, and deploy
the compatible worker. Do not reset production jobs to validate the migration.