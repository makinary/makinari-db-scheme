# Internal report source discovery — applied to shared Makinari

Only [20261123080000_connector_instance_report_sources.sql](../migrations/20261123080000_connector_instance_report_sources.sql) was applied to Makinari (`rnjgeloamtszdjplmqxy`) on November 23, 2026. The canonical SQL and both application copies matched SHA-256 `1a1d72436dc4dde8ed94e895ad160b405077e912e3cc73a6fb70238493c2d785`. The [previous connector release](20261123_connector_instance_scope.md) was not replayed.

| UTC | Evidence |
| --- | --- |
| 07:44:33 | Full rehearsal passed and rolled back. A fresh preflight confirmed 155 history records, no new objects and the original trigger order. |
| 07:44:43 | Commit acknowledged over hostname-verified TLS 1.3 with the canonical repository's ignored PostgreSQL credentials. The migration and its full-source history record committed in one bounded transaction with deployment/history locks and a PostgREST schema reload notification. |
| 07:44:52 | A fresh read-only session verified one exact-source history entry, both installed function bodies, the expected owners and privileges, trigger condition and order (`a_apply`, `b_report_sources`, `z_authorize`). The independent Supabase metadata read corroborated the installation. History now has 156 entries. |

- Six focused regressions passed on disposable PostgreSQL 17, covering account/actor isolation, omitted or revoked grants, RLS, current turns, and compatibility with the existing status call. Production checks verified browser roles cannot call the new RPC or its private helper, service-only RPC access, and denial for an unknown synthetic actor without a persisted gate row.
- The two connections, their saved policies, and metadata for two historical receipts were unchanged. There were zero direct enrollments, platform grants and dispatch claims before and after. No business query, provider execution, user permission change or application deployment was performed.
- This installs an advisory for the **internal Makinari report**; it does not give an account more access or enable the provider connector. Deploy compatible API, worker and web versions separately. Validate with a fresh, explicitly requested turn; do not replay a prior provider action. Do not reapply this migration on Makinari.