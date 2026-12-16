# Gear ingress receipts — applied

Applied only `20261130200000_gear_ingress_receipts.sql` to the linked Makinari
project (`rnjgeloamtszdjplmqxy`) on 2026-11-30. The API and schema repository
sources have SHA-256 `d9430fc06a4d1dc29c41db8f762b3a8a86c2368ce0402d4e891e95ff091530c0`.

Preflight found no existing version, table or function. The session pooler
connection verified the certificate and hostname. Schema changes and the exact
source history entry committed together, with a PostgREST schema reload notification.
At 19:06:01 UTC an independent read-only TLS session confirmed exact migration
history, table RLS, invoker security, the installed function body, denial of
table/function access to anon and authenticated, and service-role read/insert/update
and execute access. No business operation, user task replay or API deployment was run.