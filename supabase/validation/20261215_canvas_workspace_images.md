# Canvas private image confirmation — shared Makinari

On December 15, 2026 UTC, the production Data API returned `404` for `canvas_workspace_images` immediately after Canvas source admission and a successful private Storage write. The image RPC and both migration history entries were absent. A retry alone could not supply the missing RPC.

Only these migrations were approved for project `rnjgeloamtszdjplmqxy`. Each canonical file matched its web source byte for byte:

| Version | Migration | SHA-256 |
| --- | --- | --- |
| `20261215004000` | [Source confirmation lookup](../migrations/20261215004000_canvas_source_confirmation_lookup.sql) | `4716aa156619666b8c39eaf3f3ad869fe6850b9518f36c3df7dc620876403306` |
| `20261215005000` | [Workspace images](../migrations/20261215005000_canvas_workspace_images.sql) | `d2d39dc6ac712b4643bc0d245a122d9814704a16227ab81bf350fed47e3a2e56` |

The two migrations and their exact-source history entries were rehearsed with rollback at **02:43:15 UTC**, then committed together at **02:43:18 UTC** over certificate- and hostname-verified session-pooler TLS. No other migration, business data write, Storage transfer, Canvas edit or application deployment was performed.

An independent read at **02:43:34 UTC** verified both history hashes and all three function bodies. `visible_source` retained its non-bypass reader owner, private execution grant and `row_security=on`. The image RPC allows `authenticated`, not `anon`, `service_role`, the attester or the media worker. A session in the authenticated role without a user identity returned no metadata. At **02:44:05 UTC**, the live Data API returned the expected `401` / SQLSTATE `42501` naming the image function to a publishable-key request with synthetic IDs, rather than a missing-function response. The critical security check completed without findings.

The five focused web Jest suites passed (58 tests), including disposable PostgreSQL. No signed-in customer insertion was used for verification. Retry the same selected tile in the open editor to reuse its request key; if the editor has been reopened, check for an existing Canvas-ready copy first.