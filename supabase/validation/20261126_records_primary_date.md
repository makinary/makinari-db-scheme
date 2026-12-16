# Records primary date — applied

Applied only `20261126001000_records_primary_date.sql` to shared Makinari
(`rnjgeloamtszdjplmqxy`) on November 26, 2026, at **05:00:50 UTC**.
The exact-source SHA-256 is `f7fce497e718c02c0d3be40474e0de985c3ea388b5a1e722e278f2d0ed765c66`.
The canonical and web copies match. The session pooler used TLS 1.3 with full
certificate and hostname verification. A rehearsal rolled back; the schema
change and its history entry then committed in the same transaction.

Independent verification at **05:01:00 UTC** confirmed one exact-source history
entry, the nullable text column with no default, and the validated check that
the configured ID must identify a Date field in that category. Category RLS
remains enabled, with unchanged policies. The new column is writable by
`authenticated` subject to RLS, not by `anon`.

No existing category was configured, no records were updated, and no other
migration, bootstrap replay, Git publication, or app deployment was performed.
The web application must be deployed for users to configure the primary date.