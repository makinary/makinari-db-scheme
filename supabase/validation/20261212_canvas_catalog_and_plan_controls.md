# Canvas asset catalog and Robots plan controls — shared Makinari

On 2026-12-12 at 20:34:18 UTC the session pooler acknowledged the commit of exactly the two approved migrations on Makinari (`rnjgeloamtszdjplmqxy`). The connection used the canonical repository's PostgreSQL credentials and verified the certificate and hostname. The Apps database was not targeted.

| Version | Name | SHA-256 of the complete source recorded in migration history |
| --- | --- | --- |
| `20261212010000` | `canvas_asset_catalog` | `d6bdfa12a53012ce2ec559fb4a42ed8d35a1865b0764a9fbfe9a4c8d2e40fb53` |
| `20261212023000` | `assistant_plan_control` | `1ac420d188eda4853d8ab24d47dc2eb1f0a53700785b17d063331d6d059a8e27` |

Both versions, names and target objects were absent at preflight. The atomic batch was rehearsed with bounded timeouts and rolled back; a fresh connection confirmed both migrations were still absent. The same source bytes were then installed in order in one transaction with both history records. The canonical copies match the web and API source files respectively. Do not replay them on this project.

At 20:34:32 UTC a new certificate-verified connection verified the source hashes, valid indexes, private-table RLS, enabled plan triggers and RPC grants. At 20:34:33 UTC an independent read-only project connection confirmed both history entries, matching hashes, all five plan guards and the four public function grants. Canvas catalog/thumbnail functions permit `authenticated`, not `anon` or `service_role`; the plan control/read functions permit `service_role`, not `anon` or `authenticated`. An authenticated SQL session without a user identity received `forbidden` from the catalog. The critical-severity security check completed with no findings.

Local Canvas catalog/thumbnail suites passed (18 tests); plan lifecycle, authorization and competing-session database tests passed on disposable PostgreSQL. No production plan operation, customer content read, application deployment, worker job or Git publication was used to verify this rollout. The matching API/workflow and web still need deployment before relying on the new Ask tooling and card behavior; a migration does not resume an existing plan.