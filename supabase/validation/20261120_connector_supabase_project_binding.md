# Supabase connector project binding — applied

Target: Makinari (`rnjgeloamtszdjplmqxy`). Verified at 2026-11-20 03:04:59 UTC
using the canonical repository credentials over session-pooler TLS.
Only `20261120040000_connector_supabase_project_binding.sql` was applied.
Its exact SQL was recorded in migration history in the DDL transaction;
SHA-256: `fa378ca59302c35cf08567fe3579809f26228e5d6719ccf43ca2652ddb38f256`.
Canonical, API and web migration copies match. PostgREST schema reload requested.

Under lock there were no live pending/completing authorization attempts. Existing
connector and policy snapshots were unchanged apart from the new nullable column.
Independent sessions verified the history hash, both nullable columns and enabled
guards, the updated finalization function and service-only binding RPC (no EXECUTE
for anon or authenticated). Both existing connectors remained unbound.

No account was verified or bound, no provider tool was invoked, and no application
was deployed. The independent approvals version `20261120020000` was still absent
at verification. Deploy matching API/web clients before manager verification;
with Require approval enabled, that separate migration is needed for execution.
