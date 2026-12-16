# Record canvas save ambiguity — applied

Applied only `20261117223000_record_diagram_trash_guard_ambiguity.sql` to
Makinari (`rnjgeloamtszdjplmqxy`) on **2026-11-17 at 22:51:18 UTC**, with
explicit approval and credentials from ignored `.env.local`.

## Cause and correction

The deployed `guard_trashed_record_diagram_write()` declared a `source_id` UUID
variable that conflicted with the text column `records.source_id`. PostgreSQL
rejected diagram writes with `column reference "source_id" is ambiguous`.
The forward correction uses `v_record_id` / `v_site_id` and qualified record
columns. It does not change the trash lock or active/trashed write conditions.

## Execution and verification

- Confirmed linked project, known Makinari site and encrypted session-pooler TLS.
  Transport used `sslmode=require`; CA-verified TLS is not claimed.
- Checked the deployed function body exactly against the historical migration
  before replacing it. The historical migration remains unchanged.
- Executed the correction and complete-source history entry atomically under the
  reviewed deployment advisory lock and migration-history lock, with five-second
  lock and ninety-second statement limits.
- Transactional checks preserved owner, ACL, SECURITY DEFINER, search path and
  all three trigger definitions/enabled states.
- An independent connection at **22:51:20 UTC** confirmed one history entry,
  exact migration source, exact installed body, owner `postgres`, unchanged ACL
  (only `postgres` and `service_role`) and three enabled triggers.
- Canonical and web SQL copies are byte-identical. No record, node, edge or
  embedding was inserted, updated or deleted for verification.

## Local validation and limits

All 14 focused Jest tests passed, including actual socket-only disposable
PostgreSQL reproduction of the original ambiguity, successful active diagram /
node / edge writes, trash denial, restoration, rerunnable correction and denied
browser-role execution. Focused ESLint and diff whitespace checks passed.

Private application SQL/logs are in ignored
`.exports/record-diagram-ambiguity-20261117/`. Browser save after application
remains untested; no production test record was created. No unrelated pending
migration, bootstrap rebuild, Git commit/push or application deployment was run.