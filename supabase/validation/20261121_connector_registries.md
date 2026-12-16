# Connector configuration registries — applied to Makinari

- **Target:** Makinari (`rnjgeloamtszdjplmqxy`), PostgreSQL 17.6. Applied using the canonical repository's ignored credentials and linked session pooler with TLS hostname and CA verification (`sslmode=verify-full`).
- **Commit acknowledged:** 2026-11-21 02:54:37.130623 UTC. **Independent read-only verification:** 2026-11-21 02:54:49.482900 UTC.

| Canonical migration | SHA-256 recorded in remote migration history |
| --- | --- |
| [20261121024000 — external analytics datasets](../migrations/20261121024000_connector_external_analytics_registry.sql) | `23045dce3a8a9bb4c57cd0afb5065939b1d61769a9bc38cf2f7974528082fd5e` |
| [20261121031200 — Composio provider attestations](../migrations/20261121031200_connector_provider_attestations.sql) | `9576b7f7ee94fd0cbcd365a5e25e46b1bc6a204b7c57af8aae7c07229b9685ef` |

## Why no import was needed

Both existing connector accounts and both private receipts used platform-managed credentials. There were no site-owned Composio integration credentials, non-platform provider records or unresolved BYOK authorization attempts. The linked API's Vercel Production environment had neither legacy registry variable (`CONNECTOR_PROVIDER_BINDINGS` or `CONNECTOR_ANALYTICS_EXTERNAL_DATASETS`); this check inspected names, not values. Neither registry needed rows. A connection to Makinari's own project does not need an external mapping.

## Application and verification

- All three copies of both SQL files matched byte for byte. Before writing, 10 isolated PostgreSQL tests and 12 API registry/attestation tests passed. A single transaction held the deployment and history locks; it rechecked the four prerequisite hashes, the previous receipt admission predicate and the BYOK inventory before applying only the two migrations. It recorded each exact file once, checked the new objects and requested a PostgREST schema reload.
- Each private table has RLS, an exact composite primary key and a validated foreign key to sites. Neither is published to Realtime. Both lookup RPCs execute only under the service role or database owner; `anon`, `authenticated` and the restricted receipt reader cannot execute them. Application roles have no direct read or write access to either table. The private admission predicate retained its restricted reader privilege. The [RLS enabled without policy](https://supabase.com/docs/guides/database/database-linter?lint=0008_rls_enabled_no_policy) advisory is intentional for these operator-managed tables.
- In the transaction and a fresh read-only session, the correctly bound dataset lookup returned explicit absence; a mismatched site and stale connector revision were denied. A synthetic, unattested BYOK lookup returned no project. The authenticated role could not call either RPC; without an identity it could not list any private receipt. For the selected Robots instance the backend authorization check admitted workspace analytics and denied both an unrelated workspace and platform scope. No customer query or report content was read.
- An independent metadata check confirmed both history hashes, two unchanged receipt and connector counts, two policies with one catalog opt-in, zero rows in both new registries and zero platform analytics grants. The unrelated new-connection-default migration (`20261121012000`) was not applied. Deploying the compatible API/workers and validating the live Robots descriptor remain separate from this database change.