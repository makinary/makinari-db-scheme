# Application migration source reconciliation — Makinari

Read-only verification against `rnjgeloamtszdjplmqxy` before publishing the coordinated web/API release. The five files below were already installed. Copying their reviewed source into this repository does not execute SQL or change migration history.

| Version | Source | Local SHA-256 |
| --- | --- | --- |
| `20261215010000` | [Canvas library import identity](../migrations/20261215010000_canvas_library_import_identity.sql) | `ed92cddebb90f526f832b5e24aed85d97504a5e59dac51df7b7c5c9b7e3aabe6` |
| `20261215225900` | [Robot dashboard summaries](../migrations/20261215225900_robot_dashboard_summaries.sql) | `5de4adb6efd89aa5e0dd92e0188ae023521516c3ec8acb1f2eba0e7db4a0002d` |
| `20261215230000` | [Assistant recovery scan index](../migrations/20261215230000_index_assistant_respawn_scans.sql) | `0f3b1879743681a2d6f23719c8218cbdc4b8c59db589a2250134a12f55e3b798` |
| `20261215230001` | [Running-action index](../migrations/20261215230001_index_assistant_respawn_running.sql) | `4200163f34393daac3f7a9a23292aac3a65d2b8d1299a15f93fbe9ad19277c54` |
| `20261216020000` | [Assistant Records reads](../migrations/20261216020000_assistant_read_records.sql) | `3d81656a811dab0369fae1e8abee2b97dd5d3e4e03e3b5ddcbd80f5c78614f06` |

The first four match the complete SQL stored in the ledger byte for byte. Records was recorded as seven statements; the full sequence matches the local SQL after statement delimiters and surrounding whitespace are removed. Its installed function body also matches (`md5(prosrc) = 1715b3bc0a32946388bb6050ac3a1ad7`). It is stable, security-invoker and executable by `service_role`, not `anon` or `authenticated`.

This reconciliation is not approval to replay [historical exceptions](20261215_canvas_workspace_videos.md). In particular, the blocked Records bulk-trash migration and the independent HR MCP bridge are not prerequisites of these five application migrations.