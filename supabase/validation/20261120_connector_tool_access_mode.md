# Connector tool access mode — applied on Makinari

Only `20261120030000_connector_tool_access_mode.sql` was applied to Makinari
(`rnjgeloamtszdjplmqxy`), using the canonical repository credentials over
session-pooler TLS. The operator confirmed new connections were paused. Under
lock, the transaction verified no live pending/completing authorization, applied
the exact migration, compared existing connectors and policies against their
pre-migration snapshots (excluding the new column), recorded its exact source
in migration history, and requested a PostgREST schema cache reload.

A separate read-only session at **2026-11-20 02:35:02 UTC** confirmed:

- One matching history entry; source SHA-256 matches canonical, API and web:
  `6fab504f93198fa21c222f562036fdfb4e3852f128f16b8f3e6524fe270ad07b`.
- Both existing policies are `selected`. The previous RPC signature is absent;
  the new signature is executable by `service_role`, not `authenticated` or `anon`.
- Independent approval migration `20261120020000` was not recorded or applied.

No new account, tool execution, deployment, bootstrap update or live provider
call was performed. Keep creation paused until matching clients are available.
Verify the refreshed API schema in rollout smoke tests before reopening.

## Local regression coverage

- Existing policies inherit `selected` without changing tools, hosts, revisions,
  timestamps or approvals. Connectors without a policy still have no policy.
- Only verified **new** connections initialize `all` with the `assistant` host.
  Completed-attempt replay does not change an account. Approval defaults and
  the stored fallback selections for Gmail and HubSpot do not change.
- `all` is not a provider wildcard: execution is limited by the API's reviewed
  toolkit tools and its other authorization checks. The database does not
  maintain a duplicate registry.
- A single service-only `connector_update_policy` signature accepts trailing
  `p_tool_access_mode`. Old calls (with or without `p_enabled`) save `selected`
  semantics. Site-manager and expected-revision checks still apply.

From the sibling `market-fit` checkout, run `npm test -- --runInBand __tests__/connectors/`.
The migration, callback, RPC and authorization tests use synthetic data in local
socket-only PostgreSQL. A DB run requires the PostgreSQL binaries; see the
`SECURITY_TEST_PG_BIN` option in the isolated harness.
