# Assistant inference admission — production migration

Only `20261202020000_assistant_inference_admission.sql` was applied to Makinari
(`rnjgeloamtszdjplmqxy`) at 2026-12-03 03:42:25 UTC, through the linked session
pooler with TLS hostname and certificate verification. The DDL and migration
history were committed atomically. In a separate read-only session the single
history entry matched the reviewed file's SHA-256:
`b0c8f1795f78fa94cfc77f75eb4671f9effcf74e672358dde34537f319e36a68`.

The partial index was valid. The function is SECURITY DEFINER with search_path
set to pg_catalog; service_role can execute it and anon/authenticated cannot.
No production site was passed to the function, no credits were collected, and no
backend was deployed. The new Ask admission and pricing callers require a
separate backend release.
