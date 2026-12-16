# Connector catalog action admission — shared Makinari

## Applied schema

Only [20261123163000_connector_catalog_action_admission.sql](../migrations/20261123163000_connector_catalog_action_admission.sql) was applied to **Makinari (`rnjgeloamtszdjplmqxy`)** on November 23, 2026 at **11:58:31 UTC**. A new PostgreSQL connection verified the result at **11:58:33 UTC**, and an independent Supabase metadata read corroborated it at **11:58:58 UTC**. A further PostgreSQL verification passed at **12:00:44 UTC**.

- Source SHA-256: `bfbd35d532e153d0333dde15841194d97de37c4beaadb94b2aeded5e039ae484`.
- API, canonical schema and market-fit migration copies match byte for byte.
- Used only the canonical repository's ignored PostgreSQL credentials, its confirmed linked project/session pooler, mandatory `sslmode=verify-full`, the Supabase CA and TLS 1.3. No credential values are recorded here.
- The predecessor migrations were present. A transaction applied the exact candidate and exercised the predicate, then rolled back successfully at **11:55:49 UTC** before the committed application.
- The committed transaction serialized the canonical migration/history locks, used bounded lock/statement timeouts, stored the complete exact source in migration history and notified PostgREST to reload. History increased from **172 to 173**. No blanket migration push, history repair or unrelated migration was run.

## Behavior and invariants

`account_tool_allowed` no longer invokes `customer_slug` or the legacy `ordinary_tool_allowed` name gate. The obsolete `customer_slug(text,text,text)` function was dropped without `CASCADE`.

Both legacy and customer-delegated accounts use structural toolkit/slug validation, reserved Composio exclusion, and the saved `all`/`selected` policy. SQL, code, file, network and administrative action names are not capability vetoes. An empty selected policy still admits no action. Caller-side member, agent, host, account and project authorization remain required; this helper alone is not an execution grant.

The existing helper OID, owner, EXECUTE ACL, security configuration, other private function definitions, relation ownership/ACL/RLS, account rows, policy rows and ordinary completion records were compared and preserved in the transaction. Anonymous, authenticated, service and private-result-reader roles still have no direct EXECUTE permission on the private helper. The Supabase metadata tool's attempt to invoke it was denied; no permission was added to bypass that denial.

Before and after: **two connectors, two policies, zero ordinary account completion records**. No account was enrolled, reconnected or enabled; no agent/member grant, provider credential or downstream privilege was changed. Synthetic record arguments exercised policy checks without invoking any real connector or provider tool.

The security advisor still reports [RLS enabled without policy](https://supabase.com/docs/guides/database/database-linter?lint=0008_rls_enabled_no_policy) on private connector journals/gates. Their client-denied access is intentional; no browser policy was added to silence that notice. Other project-wide advisory findings were not remediated by this schema-only change.

## Application rollout is not complete

Offline release checks passed before concurrent changes were detected:

| Check | Result |
| --- | --- |
| API connectors, including disposable PGlite policy/authentication regression | 83 suites / 1,223 tests passed |
| Assistant runtime | 58 suites / 976 tests passed |
| Workflow ESM contracts | 18 suites / 301 tests passed |
| TypeScript | Passed |

A production-target API candidate was uploaded to Vercel with `--skip-domain`: `dpl_HurPPki27CX6xSjZqhXwX5gxifES` (`https://api-1uce0lw7g-uncodie.vercel.app`). It was **not promoted**. At 12:00 UTC, the existing live deployment remained `dpl_HAtqTWttVCVvvVrgwmKBsBCAs5DJ`.

Concurrent working-tree edits introduced a separate catalog-only account discovery flow while the candidate uploaded/built. Publication was stopped pending clarification about which source revision to deploy. The Vercel monitor subsequently confirmed the candidate **READY**, but it remains unpromoted; this is not rollout of the TypeScript filter removal to the live domains. No Git commit/push, web deployment or separate worker restart occurred.

The live `/api/status` endpoint already returned **503 / down** before this operation; unauthenticated `/api/connectors/connections` returned **401 / UNAUTHORIZED**. Neither is proof of a real connector action's outcome. Fresh authenticated Ask tests, actual provider permissions and any compatible worker rollout remain to be verified after the intended API version is promoted. Existing cursors/descriptors require refreshing when that API change is deployed.