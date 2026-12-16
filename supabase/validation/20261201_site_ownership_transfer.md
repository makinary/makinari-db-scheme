# Site ownership transfer — shared Makinari

Applied only `20261201010000_transfer_site_ownership.sql` to project
`rnjgeloamtszdjplmqxy` from the canonical schema repository. Commit confirmed
at 2026-12-01 21:48:38 UTC over verified TLS. DDL and migration history were
committed in one transaction. An independent read confirmed exactly one history
row with the original SQL SHA-256:
`822de3baed46ca1a0ed695644014d2306d07c38959c57e001505f9fb7cbce086`.

The primary-owner guard trigger is enabled. The transfer RPC is executable by
`service_role`, not `anon` or `authenticated`; the private approval table is
empty. Ten transfer tests passed on disposable local PostgreSQL. No ownership
transfer was executed on shared Makinari, and no application was deployed.
