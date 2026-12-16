# Connector repair migrations — 2026-11-19

Target: Makinari (`rnjgeloamtszdjplmqxy`), explicitly approved by the user.

Applied, in order:
- `20261119223000_connector_identity_guards.sql`
- `20261119223001_connector_manager_serialization.sql`
- `20261119223010_connector_revocation_dispatch.sql`

Initial five connector migrations were already recorded. The old schema lacked
`connectors.revocation_dispatched`, reproducing SQLSTATE `42703` on the catalogue
projection even with `LIMIT 0`.

Canonical CLI dry-run detected unrelated historical local/remote differences.
Instead of repairing history, a temporary CLI workspace fetched actual remote
migration files and added only the three exact canonical repair files. The dry
run listed precisely those three; push succeeded; final dry-run reported up to date.

Read-only verification confirmed:
- All three versions recorded in `supabase_migrations.schema_migrations`.
- `revocation_dispatched` and `actor_verified`: NOT NULL, default false.
- Instance-agent, queue-actor and recovery-provenance guards enabled.
- Manager lock function includes authority row `FOR SHARE` locks.
- Revocation claim EXECUTE allowed to service_role, denied to anon/authenticated.

Historical queue rows are intentionally not certified: authenticated actors must
re-enqueue them. No provider calls, OAuth, deployment or live authenticated browser
acceptance occurred. The project-wide security advisor also reported broader RLS
and function exposure findings; these were not changed by this scoped operation.
See [Supabase security advisor guidance](https://supabase.com/docs/guides/database/database-linter).