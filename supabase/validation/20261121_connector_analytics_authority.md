# Direct connector analytics authorization — applied to Makinari

- **Target:** Makinari (`rnjgeloamtszdjplmqxy`), PostgreSQL 17.6. Used the canonical repository's ignored credentials and linked session pooler with `sslmode=verify-full`.
- **Commit acknowledged:** 2026-11-21 02:12:08.546308 UTC. **Independent read-only verification:** 2026-11-21 02:12:16.542428 UTC.
- **Only migration:** [`20261121020000_connector_analytics_authority.sql`](../migrations/20261121020000_connector_analytics_authority.sql). SHA-256 `0af8d7ce0c996a7845103615005a68ac43f627d950201b613df6f85783c6a0fe` matched the API and web copies and the single remote history entry.

The three prerequisite migration hashes and the previous private visibility predicate were checked before applying. The protected transaction acquired the deployment and history locks, locked the receipt table without waiting, applied the migration, recorded its exact bytes, checked the postconditions and requested a PostgREST schema reload.

## Verification

- Both the deployment transaction and a new read-only session checked the five installed function bodies, owners, search paths and caller privileges. RLS is enabled on the private grants and receipt tables. The issuance trigger, uniqueness index and four receipt scope columns are present. Neither table is in the realtime publication.
- For the selected connector and instance, the backend authorization RPC admitted the workspace `paid_sales` source and denied both platform scope and an unrelated workspace. These checks evaluated access only: no provider query, customer facts, report contents or user JWT were used.
- An independent project metadata read confirmed one exact history entry, zero platform grants, and one pre-existing receipt with no analytics markers. No new receipt was created. The separate new-connection-default migration `20261121012000` remains unapplied.
- Security Advisor reports [RLS enabled without a policy](https://supabase.com/docs/guides/database/database-linter?lint=0008_rls_enabled_no_policy) on `connector_result_private.analytics_grants`. This is intentional: ordinary application roles must not read or issue entitlements directly. Existing database administration privileges are outside that boundary.
- Before application, 5 isolated PostgreSQL authorization tests and 12 API tests for direct queries, authorization and native sources passed. This does not establish live provider or deployed API compatibility. Deploy the matching API and validate separately on an approved test connection; no global access was granted as part of this migration.