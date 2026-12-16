# Robots connector catalog and private results — applied to Makinari

**Project:** Makinari (`rnjgeloamtszdjplmqxy`). **Database:** PostgreSQL 17.6.
**Commit acknowledged:** 2026-11-21 00:40:38.229824 UTC. **Independent read-only verification:** 2026-11-21 00:41:24.973138 UTC.

| Exact migration, in application order | SHA-256 (canonical, API, web and installed history) |
| --- | --- |
| [`20261120235000_connector_catalog_reads.sql`](../migrations/20261120235000_connector_catalog_reads.sql) | `69b6b586720e303bed0c6c6ffa96a2f9d78ae65aa6d00faf12248e2ad0fb0d45` |
| [`20261121002000_connector_private_results.sql`](../migrations/20261121002000_connector_private_results.sql) | `4640bacb29aa2747ea26762fa048fd9a7793ea3a2a10954bfc1460ac22d16f97` |

## Application and verification

- Confirmed the linked project, the canonical repository's ignored PostgreSQL credentials and the project-specific session pooler. The client verified both the hostname and the Supabase root certificate (`sslmode=verify-full`). Prerequisite RPCs, composite unique indexes and the migration role's ability to create roles and grant membership in `authenticated` were checked before writing.
- Both versions and their new objects were absent. A single transaction acquired a deployment advisory lock, the migration-history lock and a no-wait lock on the small policy table. It applied only these two migrations and stored each complete canonical file as its own history entry. The privilege and schema checks ran before commit. A PostgREST schema-reload notification was included in the transaction.
- A fresh read-only connection confirmed both history entries and hashes, the installed bodies of all ten new functions, and the intended public RPC owners, search paths and execution privileges. Each existing policy was unchanged apart from the new `catalog_reads` column, which is `NOT NULL DEFAULT false`. The prior signature of `connector_update_policy` was preserved. **2 policies, 0 opt-ins, 0 private reports** at verification.
- The private reports table has RLS, an owner/expiry read policy, four validated foreign keys and three valid indexes. It is not published through `supabase_realtime`. `anon`, `authenticated` and `service_role` have no direct table or private-schema access. The three authenticated result RPCs are owned by `connector_result_reader` (no login, superuser or RLS bypass); the reader inherits `authenticated`, not the reverse, and retains no `CREATE` on `public`. A read-only authenticated-role probe without user identity produced an empty list and no report or follow-up choice. No real user was impersonated. The service role cannot invoke the result-read RPC.
- The project-wide Security Advisor was consulted. The authenticated result/list/choice RPCs intentionally use a restricted definer; review their exposure against [Supabase's authenticated SECURITY DEFINER guidance](https://supabase.com/docs/guides/database/database-linter?lint=0029_authenticated_security_definer_function_executable). This was not a remediation of unrelated project-wide findings.
- Before application, both focused regression suites passed on disposable local PostgreSQL (11 tests). Positive owner access and denial after revocation were tested there, not against live accounts. A second project-scoped metadata read independently matched both stored hashes and confirmed RLS, the restricted role and the zero opt-in/report counts.

## What remains separate

No connector was enabled, no external provider or report query was executed, and no customer reporting view was created. Deploy the compatible API and web and validate on an explicitly authorized disposable connection before enabling any account. Historical QA bootstrap packaging was left unchanged: it does not yet contain the connector prerequisite chain. No other pending migration, including the separately gated Zavu cutover, was applied in this operation.
