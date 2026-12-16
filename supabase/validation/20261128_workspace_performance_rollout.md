# Shared Makinari performance migrations

Target: `rnjgeloamtszdjplmqxy`. Completed 2026-11-28 02:12:25 UTC over the project session pooler with mandatory TLS. Only the five versions below were applied. The seven message indexes were built individually with `CREATE INDEX CONCURRENTLY`, followed by `ANALYZE public.messages`. The local candidate-plan regression passed with this version before application.

| Version | Canonical source SHA-256, independently matched to remote history |
| --- | --- |
| 20261128031000 | `5d07caa2323a1fc6df078d39c840c747704551265275eec1b5da26c915aca7fc` |
| 20261128032000 | `518be971b73e1728c69fabd79cca5b61374cc7646911819c5497f3dcf6306c89` |
| 20261128033000 | `2a9973232c7ddce008ccf6246d3e8c1b528ddb33f09e04be5716759ebdf8d948` |
| 20261128034000 | `8ac50b3c0979ac7930b0d2634336489b3416a041d46874b46691a95771c140f7` |
| 20261128035000 | `e5cfef6de8f1863cf122069117b428010cb73b7f748b5f3d12639ec4b2f61512` |

The first client invocation timed out after the first three history entries had committed. Independent inspection found all nine indexes ready and valid and no remaining rollout session. Only the two outstanding transactional migrations were then applied.

Postflight: all five source hashes matched, nine indexes were ready and valid, and the project reported `ACTIVE_HEALTHY`. The asset summary retained authenticated (not anonymous) execution. The status normalizer retained service-role (not authenticated) execution. In a read-only service-role smoke test a synthetic HTTP 503 normalized to `down` and an empty instance list returned zero rows. No application deployment, user-data test, or production latency benchmark was performed.