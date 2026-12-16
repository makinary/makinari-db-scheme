# Canvas schema installation — shared Makinari

Verified independently on 2026-12-11 at 19:53:42 UTC on `rnjgeloamtszdjplmqxy` over certificate-verified session-pooler TLS. The first 16 migrations were rehearsed with rollback, then committed with exact-source history. The 17th migration validated the log constraint in a separate transaction. No unrelated migration, application deployment, site enrollment, worker or paid processing was activated.

The remote history matched the canonical files byte for byte. The instance log check was validated, the private bucket was non-public, four public Canvas tables had RLS enabled, and all five inspected triggers were enabled. An authenticated session without user identity received all feature flags false; anon could not execute the command RPC and authenticated could not claim worker jobs. No customer content was read for this verification. The managed Storage upload/pin/delete and original/clone denial journey was not performed; complete it on disposable test data before feature enrollment.

| Migration | Verified SHA-256 |
| --- | --- |
| `20261210010000_canvas_storage.sql` | `61a1c9bb584e2f254080f926c15e6cc286513496a541c0c12ab87accb96219b5` |
| `20261210010100_canvas_reads.sql` | `c48f4bc32f33c5340d8c33d2910531f34fefa0168493eb4765f5f3d0f796a449` |
| `20261210010200_canvas_inputs.sql` | `cff22d8f2633a5994170921b114f9c7bb8ac5729e00d75c09f44916289d5fcf3` |
| `20261210010300_canvas_commands.sql` | `2ce392868044e490ab48cc7cd7d5c06e9f426243496a277f621dfa7a082ca287` |
| `20261210010900_canvas_source_uploads.sql` | `9a6557093273665b0ce630be4052ea6f7fb58a131dcf054b56893446132b8fb8` |
| `20261210011000_canvas_media_storage.sql` | `380fe4c1aca19675fd8b5c8ffb3de4ba0e1dc64210bc5e662cbc3e3df23bb961` |
| `20261210011100_canvas_media_bindings.sql` | `2e7710e649c551ccb5e89e0c818f58b841014dbaa09398f180fae54f67927a36` |
| `20261210011200_canvas_media_reads.sql` | `201b27079fb81652d55e2d3520eb896ca48fc7c1d80b8fbc5370b5d0ebf79b55` |
| `20261210011300_canvas_media_worker.sql` | `a11681c232736421248e3b5f8e18734f3e906632f88c72df793430af601b657a` |
| `20261210012000_canvas_workspace_scope.sql` | `7a68611ed8783aebfe8cbf626e7d15408b19f6337d58af26e87e2e24a776669f` |
| `20261210013000_screen_assistant_admission.sql` | `5817fed633ed988960c9f9cd9eafe1240981b86bf1676cbd795d523728bad390` |
| `20261210014000_canvas_source_object_admission.sql` | `2243e9bc4ab3b65719594029a62773c377ec10815021617640caab2946150914` |
| `20261210014500_canvas_verified_library.sql` | `551f6805910b5eb939a7a3e483106129fc922926485909a31e12557adfb7fa3f` |
| `20261210014600_canvas_media_execution_roles.sql` | `f28d2e120c53cb56ad547b0e34d6af1c4dd6a09ef66f940f3eff8d45c832cf4c` |
| `20261210023000_canvas_assistant_navigation_scope.sql` | `fa98ec4b9b9bae387f0a55ec19be47610482cbf7f320cabaf1d0d843b10758ee` |
| `20261210025000_canvas_html5_bindings.sql` | `b754dbf8c6f5aec24df7b023822211c2a4ff39c245e9e0529363d38fb4880ab1` |
| `20261211010000_screen_node_check_validation.sql` | `ee3e40c25d79f7a8cce0bb0a86dadc351fd792e281a2354aa0c270ebddf0019c` |

## Editor general availability — 20:00:46 UTC

`20261211021000_canvas_editor_general_availability.sql` (`93d0d8c10b16d62b746244cd2c47894462fb8626d02dba4ebb14896a95e03af8`) was rehearsed with rollback, applied and independently verified against exact-source history. The base editor now uses workspace authorization without an enrollment row. Pending binding proofs reference the workspace directly. All six live functions that used the old editor switch no longer depend on it. Anonymous RPC access remained closed; an authenticated role without a user identity received all flags false. No assistant or media opt-ins were present or added. Local PostgreSQL tests covered new and existing workspaces, a bound revision without enrollment, foreign/inactive/blocked users and zero media jobs/debits. No browser session or managed Storage erasure flow was exercised during this release.
