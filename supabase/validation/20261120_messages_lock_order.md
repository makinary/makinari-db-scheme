# Message lock order — applied; Records correction blocked

## Applied scope

Only `20261120232100_messages_lock_order.sql` was applied to Makinari
(`rnjgeloamtszdjplmqxy`) on **2026-11-20 at 22:28:56.292755 UTC**, with explicit
operator approval and credentials loaded from this repository's ignored
`.env.local`. No credential was printed or added to Git.

The canonical and web migration files are byte-identical. SHA-256:
`f53725e3b3719d8cec682892c8d1e02f876eba03079fa3184ae0d672f116441c`.

The migration serializes message writes on the conversation before inheritance
locks, removes the conflicting summary advisory lock, and preserves exact count
and last-message summaries. The legacy timestamp trigger retains `updated_at`
but no longer overwrites `last_message_at` with an older inserted timestamp.

## Execution and verification

- Confirmed the configured host/pooler user belongs to the linked project.
  Connected as `postgres` over encrypted session-pooler TLS with
  `sslmode=require`; CA-verified TLS is not claimed.
- Preflight matched the two exact audited function body hashes and the migration
  version was absent. No active message transaction or lock waiter was observed.
- Used deployment advisory lock `(734210, 1)` and a migration-history table lock.
  Acquired `SHARE ROW EXCLUSIVE` on conversations/messages with `NOWAIT`, aborting
  rather than queuing behind existing writers. This is a brief atomic DDL pause,
  not a claim that external workers were operationally paused.
- Applied only the approved SQL body and its complete-source history row in the
  same transaction, with five-second lock and thirty-second statement limits.
- Transactional postchecks preserved the old functions' owners, ACLs, security
  modes and search paths; all unrelated message/conversation triggers, table
  privileges/RLS settings and policies remained unchanged.
- An independent read-only connection at **22:29:14.891132 UTC** confirmed one
  history row, exact stored source, all three installed function body hashes,
  and both new BEFORE triggers plus the updated summary trigger enabled.
- New `lock_message_conversations()` belongs to `postgres`, is a definer with
  `search_path=pg_catalog`, and grants execution only to `postgres`. No browser
  or service-role direct execution was granted.
- A separate Supabase read at **22:29:16 UTC** confirmed zero pending locks and
  the unchanged cumulative deadlock counter of two. This short observation is
  not a post-deployment workload benchmark.

No message/conversation test data, historical backfill, webhook invocation,
application/worker deployment, session termination, Git commit/push or unrelated
migration was performed. Private execution SQL and receipts are under ignored
`.exports/messages-lock-order-20261120/` with restricted file permissions.

## Validation and operating limits

Before application, the web repository's two focused Jest suites passed all
13 tests, including disposable PostgreSQL reproduction of both old deadlocks,
successful corrected concurrent inserts, NOWAIT conflicts, cascade behavior,
summaries and permission checks. Production browser/worker acceptance remains
unverified; no production message was sent to test this change.

Child UPDATE/DELETE contention can now return `55P03`; stale fixed snapshots can
return `40001`. These are aborted operations, not successful saves. Retry only
after rollback and when the complete operation is safe; never automatically
repeat an external message send. Arbitrary cross-conversation batch order,
UPSERT and unrelated locks are not guaranteed deadlock-free.

## Records migration deliberately not applied

`20261120232000_records_lock_concurrency.sql` remains outside this canonical
migration directory. The reviewed candidate still has these blockers:

1. Restoring 15,004 records adds one advisory lock per record despite an existing
   exclusive site lock. Local reproduction regressed from 458 ms to a 51.5-second
   `53200` shared-lock-memory failure; row-by-row `pg_locks` scans add overhead.
2. The current worker saves four node embeddings of one record concurrently.
   The proposed per-record try-lock rejects those ordinary writes with `40001`.
3. The canvas interprets that transient `40001` as a real revision conflict,
   disables Save and prompts a reload that discards local edits.

Candidate SHA-256 at this decision:
`9673717de36a338a0dcb5d851b754b3b8c13df2a3a6cb943c35e0b0447fc80f2`.
Independent verification confirmed zero Records migration-history rows and no
`records_lock_private` schema. Correct and retest the migration and callers
before bringing a replacement into the canonical applied history.

The fresh-QA bootstrap was not rebuilt or replayed. Its unchanged 226-file /
80-upgrade static validation and all nine validator tests passed after adding
the separate canonical message migration.