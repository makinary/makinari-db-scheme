# Stalled assistant turn recovery — production migration

Applied only `20261203010000_pause_stalled_assistant_turn.sql` to Makinari
(`rnjgeloamtszdjplmqxy`) at 2026-12-03 03:49:44 UTC via the linked TLS
session pooler with hostname and CA verification. Function creation, grants,
exact-source history and PostgREST schema reload notification committed together.

Independent read-only verification at 03:49:58 UTC confirmed that the stored
function body matches the history source, and its SHA-256 matches the canonical
and API copies: `e7cfb7e7290ba839b3d3fa9d9318b2f03a716e68b7f597a13afbfd0626b9d8b2`.
The function is SECURITY INVOKER with an empty search path. Execution is granted
to service_role and denied to anon and authenticated. The offline PostgreSQL
regression for the pause, notice rollback and queue admission passed.

No production turn was passed to the function. Deploy the matching API cron
separately; installing the function alone does not pause or resume any turn.