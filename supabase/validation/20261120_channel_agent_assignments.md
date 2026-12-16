# Channel agent assignments — applied to Makinari

| Item | Verified value |
| --- | --- |
| Project | Makinari (`rnjgeloamtszdjplmqxy`), `public` schema |
| Migration | [`20261120231000_channel_agent_assignments.sql`](../migrations/20261120231000_channel_agent_assignments.sql) |
| SHA-256 | `8be631ffc3e4e7f8e11a78343687fba86e5eb9d2c5161d058272ec952b27816c` |
| Commit acknowledged | 2026-11-20 22:54:46.947563 UTC |
| Independent read-only verification | 2026-11-20 22:56:07.300557 UTC |

The approved target was verified against the linked project ref, the direct host in the ignored credential file and the project-specific session pooler identity. PostgreSQL confirmed TLS (`sslmode=require`; CA verification is not claimed). Preflight checked the helper functions, column types, unique settings key and absence of this migration and its objects. The higher Messages version already existed; the application targeted this single file rather than pushing pending migrations.

The first client attempt did not confirm completion. Before retrying, a separate connection confirmed that neither history, tables nor RPC existed and that there was no outstanding deployment session or deployment lock. The successful transaction held the deployment advisory lock and migration-history lock, used a no-wait lock on the referenced sites table, and committed the DDL, exact-source history row and schema reload notification together.

## Verification

- Exactly one `supabase_migrations.schema_migrations` row contains the complete file, with the same SHA-256 as the web and canonical working copies. Both composite primary keys and the two validated cascading foreign keys are installed.
- RLS is enabled on `channel_agent_assignments` and `channel_agent_assignment_history`. Authenticated sessions can read assignments only through the site/location policy. Neither table permits direct writes by `anon`, `authenticated` or `service_role`; none of those roles can read the audit table.
- `set_channel_agent_assignment(uuid,text,uuid,integer)` has the reviewed body, definer ownership by `postgres` and an empty search path. Only `authenticated` has a non-owner execution grant. Read-only role probes confirmed the anonymous assignment-read denial, authenticated and service-role audit-read denials, and no visible assignments for an authenticated role without a user identity.
- Independent verification counted **zero assignments and zero audit events**. No production test write, user impersonation, provider request or application deployment was performed. Authorized writes, revision conflicts, tenant isolation and auditing were exercised separately in disposable PostgreSQL; the two focused web Jest suites passed 41 tests including the route checks.

This is configuration storage, not responder activation. No live message routing changed. `20261120232100_messages_lock_order` was not rerun and `20261120232000_records_lock_concurrency` remains unapplied. The separate fresh-QA bootstrap was not rebuilt or replayed.