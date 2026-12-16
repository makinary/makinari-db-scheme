# Value-aware Records field edits — applied

Applied only the following migrations to shared Makinari (`rnjgeloamtszdjplmqxy`),
with explicit approval. A fresh connection verified the result at **02:52:14 UTC
on November 24, 2026**.

| Migration | Exact source SHA-256 |
| --- | --- |
| `20261124010000_records_field_value_compatibility.sql` | `7fbef55294fcd2d2ba1e69dcf6a2b0ee78a887e0e6395ee6fa6f09dc9d4d7dbd` |
| `20261124011000_records_schema_write_fence.sql` | `c0e0060b21f5093be9514a3744af195ee256dbc15cb02455787d5bc459caf250` |

The session pooler connection used TLS 1.3 with full certificate and hostname
verification. A rehearsal rolled back successfully. Application committed both
changes and both exact-source history entries in one transaction, with a
five-second lock timeout and a ninety-second statement timeout.

Independent verification confirmed one history row for each migration, matching
source digests, both enabled category validation and version triggers, and an
unchanged category trash fence. The save RPC is `SECURITY INVOKER`, executable
by `authenticated` and not `anon`. The compatibility helper and category
trigger functions are not directly executable by either browser role.
Representative empty-field and stored-value checks ran without business DML.

No customer record or category was edited. The separate Records contention and
document modification-time migrations were not applied. No browser test or app
deployment was performed. The old UI can use the less restrictive database
field guard, but app-side version checks require a compatible app deployment.

The canonical SQL matches the web repository byte for byte. Static bootstrap
validation passed (226 files, 80 upgrades); the pinned bootstrap was not rebuilt
or replayed. Private receipts are in ignored `.exports/records-field-edit-S8kUaK/`.