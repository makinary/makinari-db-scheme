# Robots catalog actor location ACL — applied to Makinari

- **Target:** Makinari (`rnjgeloamtszdjplmqxy`), PostgreSQL 17.6, via the linked session pooler with `sslmode=verify-full` and the canonical repository's ignored credentials.
- **Applied:** 2026-11-21 01:32:58.265202 UTC. **Independent read-only verification:** 2026-11-21 01:33:26.330869 UTC.
- **Exact source:** [`20261121013000_connector_catalog_actor_location_acl.sql`](../migrations/20261121013000_connector_catalog_actor_location_acl.sql); SHA-256 `e66cc72da64814ae3daa738b0b9014dc37fda57508d012ef66d50145c6c7f8a5` in migration history and all three working copies.

## Cause and change

A direct Ask catalog search returned `ACCESS_DENIED` before calling the external provider. Its backend role could execute the admission RPC but correctly lacked SELECT on `public.site_member_location_restrictions`. PostgreSQL checks relation privileges even when the owner branch of the predicate would otherwise succeed. The local fixture previously granted broad table reads to the service role and did not catch this mismatch.

Only the execution mode and fixed, empty search path of `public.connector_catalog_read_actor(uuid,uuid,uuid,uuid)` changed. The migration checks the predecessor body and grants before elevating it. Function owner, OID, boolean authorization body, host/member/agent restrictions and EXECUTE ACL were preserved. No table grant, policy update, reporting view, external account query or deployment was performed. The pending new-account default was not applied.

## Verification boundaries

The transaction acquired the deployment and history locks, stored the exact migration file in one history row, verified function/table ACLs and requested a schema-cache reload. Before commit and again in a separate read-only session, `service_role` successfully evaluated both the actual instance's actor check and private result destination readiness. A mismatched site and a missing agent were denied. The service role still cannot select any location restriction column, and `anon`, `authenticated` and the private result reader cannot call the actor RPC directly. An independent project metadata read confirmed the repair and that the selected account's catalog read flag remained on.

Thirteen local PostgreSQL tests covered catalog admission and private delivery, including restricted members and a blocked migration on unexpected execution grants. The full local API connector suite passed (727 tests), including distinguishing a server-side actor-check privilege failure from an actual actor denial. No production user JWT was impersonated, report rows opened or additional chat turn submitted. The target workspace did not have a published-report namespace at verification time. Broader project [Security Advisor findings](https://supabase.com/docs/guides/database/database-linter) are outside this repair.
