# Connector workspace access — applied

Target: Makinari (`rnjgeloamtszdjplmqxy`). Verified at 2026-11-20 01:26:55 UTC.
Only `20261119223011_connector_workspace_access.sql` was applied, using the canonical
repository credentials over session-pooler TLS. All eight connector prerequisites
were already recorded. The operator confirmed new connections were paused.

The transaction rechecked that no unexpired pending or completing authorization
existed, applied the DDL and recorded its exact SQL in migration history. It
compared the existing connector (excluding the new column), member and agent
permissions, and policies under lock before commit. They were unchanged.

An independent session confirmed one existing account in explicit mode, the mode
guard enabled, and the listing RPC executable by service_role but not authenticated.
The recorded SQL SHA-256 matches the canonical, API and web copies:
`29c802f7b46e0cfc167847ae26799dd064fdc908cf6b83a830706976331fd970`.

No new account, provider call, deployment or bootstrap export was performed.
Resume new connections only after the matching API and web sharing disclosure
are available.
