# Unverified outreach moderation protection — applied

Applied only `20261202120000_protect_unverified_outreach_moderation.sql` from
the web application commit `5d1f446a5` to Makinari (`rnjgeloamtszdjplmqxy`) on
December 2, 2026 at 23:12:58 UTC. The SHA-256 of the applied SQL was
`0dbecd935b9f80ca062d3c59c8d7934e7212f6682bca637a924db210095f3321`.

The session pooler connection verified the server certificate and hostname.
The prerequisite migration and both moderation RPC bodies matched the reviewed
source. The predicate replacement and exact-source history entry committed in
one transaction. An independent read-only session verified the single history
entry, installed body, unchanged owner and privileges, and anonymous execute
denial at 23:13:00 UTC. Synthetic inputs under the authenticated role verified
that ordinary pending proposals remain eligible, while unverified messages,
dispatching outreach, and chat-intervention messages are excluded.

All 178 focused Jest tests passed, including the disposable PostgreSQL suite.
No production messages were read or mutated, no unrelated migrations were
applied, and no application was deployed.