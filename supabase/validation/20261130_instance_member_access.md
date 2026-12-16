# AI Workspace instance sharing — gated rollout

**Rollout:** `20261130210000_instance_member_access.sql` was applied through the
canonical schema repository to shared Makinari and independently verified at
2026-11-30 19:46:47 UTC. The roster RPC is executable by authenticated users;
the grant and mention RPCs remain disabled. Deploy and verify the write and
execution guards (including direct upstream callers) before granting execute
on the two mutation RPCs in a forward migration and enabling the client.
Grants cover the instance and its RLS-visible history, not a redacted excerpt.
Linked secrets and sessions retain their previous boundary. No application
or upstream service was deployed as part of this migration.

The prior attempt rolled back; the corrected migration and history entry committed together over verified TLS. The independently verified history SHA-256 is `5c1f546906ec757bdccd6d7a6d27b4bcef86eb6198c56a49bf9bde3d864aee72`. Both probe roles are NOLOGIN without BYPASSRLS. Eight disposable PostgreSQL regression tests passed. No customer grants or notices were created.
