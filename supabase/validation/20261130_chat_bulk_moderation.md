# Workspace-wide chat moderation — applied

Applied only `20261130191000_bulk_conversation_moderation.sql` to the linked shared Makinari project (`rnjgeloamtszdjplmqxy`). The prerequisite `20261123233000_workspace_screen_scope.sql` already had an exact-source history entry and matching installed function body; it was not replayed.

The session-pooler connection verified the server certificate and hostname. The four function definitions, grants and exact-source migration-history entry committed together. PostgreSQL notified PostgREST to reload its schema. An independent read-only session verified one history entry, the installed function bodies, invoker security and execute privileges at **2026-11-30 18:53:27 UTC**. An authenticated-role count without an actor was denied. No bulk action was run against production messages, no customer data was changed and no application was deployed. The two targeted offline API/PostgreSQL suites passed (30 tests) before the migration.
