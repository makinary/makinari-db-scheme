# Hosted connector onboarding — shared Makinari

Only migration `20261124000000_connector_hosted_onboarding.sql` was applied to
project `rnjgeloamtszdjplmqxy`. A fresh connection verified it on 2026-11-24 at
00:43:20 UTC. SHA-256: `75bcc1f796b50c215a0b856bb71c2c6570086a3abe11cf797a23258acc422150`.

The session pooler used TLS 1.3 with `sslmode=verify-full`. A transaction rehearsal
rolled back before the actual application. Schema changes and the exact-source
history entry committed together. History increased from 180 to 181 rows, the
source digest matched, all three check constraints were validated, and the new
trigger was enabled. Neither browser role had execute permission on its function.
PostgREST was notified to reload the schema.

The database had two connector accounts, two attempts and two policy rows before
and after; both historical attempts remained `legacy`. The four isolated tests for
this migration passed. No provider was called and no web, API or worker deployment
was performed. This does not establish live acceptance of the hosted flow.