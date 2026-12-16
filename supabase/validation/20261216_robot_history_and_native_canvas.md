# Robots history, file receipts and native Canvas — applied to Makinari

On 2026-12-16 at **04:24:50 UTC** the following three migrations were acknowledged together on project `rnjgeloamtszdjplmqxy`. The session used the canonical schema repository's PostgreSQL configuration and certificate/hostname-verified TLS. Before installation, all three versions, the history views and the native entry points were absent. The same SQL and history inserts were rehearsed in a transaction with bounded waits and rolled back; absence was checked again before commit.

| Version | Source | SHA-256 of the complete stored migration |
| --- | --- | --- |
| `20261215234500` | [instance_log_history](../migrations/20261215234500_instance_log_history.sql) | `3afd86d010a62b8f68f1cefe7b313ada92bc9f4dadc3182a403a1a60603a8b63` |
| `20261215234501` | [instance_log_file_receipts](../migrations/20261215234501_instance_log_file_receipts.sql) | `5584b57b550772b599afb95ccae2330fce03bcfc2b55c4edac601b203af12406` |
| `20261216010000` | [native_canvas_tools](../migrations/20261216010000_native_canvas_tools.sql) | `ac3d7a04a569551d8db75a409f37d510a45c98f31d967dc3d0f41081f9e8c7a1` |

All three canonical SQL files match the web sources. The native Canvas migration also matches the API source. A fresh connection verified one history entry per version, exact stored bytes, invoker views, execution grants, the proof trigger and the private head helper. The base log, Canvas and turn-head table permissions, row-security flags and policy expressions matched their preflight snapshot. A synthetic nonmember under `authenticated` saw no rows for the synthetic target and could not inspect a native action. Pure-function checks confirmed bare/wrapped catalog redaction, ordinary public results and rejection of external file URLs. PostgREST returned `401 / 42501` for all three views under the public key, rather than the pre-install `404 / PGRST205`. Health and critical security checks returned no findings at verification time.

## Local regression evidence and limits

- 94 web tests for history, file receipts, projections and disclosures; nine native Canvas tests (including SQL mirror equality and both real PostgreSQL lock orders); 132 API Canvas tests. Offline history browser tests passed in Chromium and WebKit. Web type checking and ESLint on the changed TypeScript passed.
- No customer records were created or changed, no production Canvas command was executed, and no application release or Git push was part of this operation. Positive authorization and concurrent writes were exercised in disposable PostgreSQL, not with a production member or a paid model. A signed-in restricted-member Data API journey is still a web rollout check.
- These migrations do not fix assistant workflow checkpoint replacement after a private-context read failure. That is an independent API code issue to resolve before shipping the local application changes.