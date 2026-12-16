# Canvas 11000 / 11300 — local compatibility evidence, remote application on hold

**Subsequent deployment:** [17 migrations applied and verified on shared Makinari](20261211_canvas_production_rollout.md). The rehearsal notes below predate installation.

The December 11 read-only inspection found no Canvas installation on shared Makinari. The candidate below includes the subsequent object-retirement and log-lock changes. This is not a deployment record or release approval.

| Pending migration | SHA-256 |
| --- | --- |
| `20261210011000_canvas_media_storage.sql` | `380fe4c1aca19675fd8b5c8ffb3de4ba0e1dc64210bc5e662cbc3e3df23bb961` |
| `20261210011300_canvas_media_worker.sql` | `a11681c232736421248e3b5f8e18734f3e906632f88c72df793430af601b657a` |
| `20261210013000_screen_assistant_admission.sql` | `5817fed633ed988960c9f9cd9eafe1240981b86bf1676cbd795d523728bad390` |
| `20261210014600_canvas_media_execution_roles.sql` | `f28d2e120c53cb56ad547b0e34d6af1c4dd6a09ef66f940f3eff8d45c832cf4c` |
| `20261211010000_screen_node_check_validation.sql` | `ee3e40c25d79f7a8cce0bb0a86dadc351fd792e281a2354aa0c270ebddf0019c` |

`13000` installs a NOT VALID check. Commit before the separate `20261211010000` validation. Storage reads exclude archived objects and delete markers. A lock on the exact object generation serializes the user prepare/finalize steps with retirement. Retirement clears both pending and published proof, with cascading cleanup of derived evidence. Verify deletion through the managed Storage API on a matching disposable project before rollout.

**Source verification.** The authenticated upload prepares an expiring, exact catalog/Storage generation. A separately authorized attester confirms byte evidence, not user rights. Only `canvas_verify_source` in the original user's live request can consume that proof and publish; it checks both owners, current RLS, write permission and the tuple again. Reads still intersect the verified tuple and uploader with current visibility. Matching hashes, a worker `sub` or the existence of a prepare are not authorization. Neither migration writes JWT parameters, changes the gateway role, or grants temporary access to `service_role`.

**Background work is not supported.** The worker has no authenticated user request in which to evaluate original-actor RLS. A queued job can be marked `blocked / admission_unavailable`, with no lease, bytes, provider dispatch or debit. The existing unknown-outcome path can retire an uncertain operation, not redispatch it. `25000` checks both Canvas and revision under the reader's RLS; a visible copy cannot authorize the original job. Keep the scheduler and paid flags off. Do not issue user tokens to the worker or grant worker RPCs to users.

**Disposable replay.** The web checkout's `__tests__/canvas/database/media-deployment-postgres.test.ts` connects via a private Unix socket with a non-superuser executor that cannot install a function with the legacy parameter setting. It exercises the ordered Canvas/screen migrations through `25000`, with separate `authenticator`, user, reader, runtime, attester and worker roles. It tests successful installation with representative rights and transaction rollback on missing role delegation, owner transfer or managed-table policy/trigger rights. `media-postgres.test.ts` and `binding-authority-postgres.test.ts` test current claims, revocation, owner and generation changes, expiring proofs, a restricted original revision vs. a visible clone, and worker denial even with an otherwise valid lease. Managed Auth and Storage are not part of plain PostgreSQL; synthetic fixtures are not hosted compatibility evidence.

**Results on PostgreSQL 17.11.** Of 61 web database cases, 54 passed on the broad run and seven timed out starting local `psql`/`initdb`; all seven passed on focused reruns. This was not a single uninterrupted green run. The 32 focused web upload/media tests and 16 sibling API media tests passed; the latter use local decoders and synthetic responses, not a live job or charge. ESLint passed on the changed web code and tests.

**Lead's preflight before any remote decision.** Request sanitized read-only `auth.uid()` and `auth.jwt()` definitions, executor identity, server version, direct and effective `ADMIN`/`SET`/inheritance memberships, protected relation/function owners, applicable RLS policies and effective ACLs. No JWTs, keys, connection strings or customer rows. In an approved matching disposable environment verify:

- `11000` and `13000`: role creation, delegation of `authenticated`, effective `SET` into the new function owner and temporary schema `CREATE`. The files grant the new owner to `postgres`, which need not be the migration executor. Reader/runtime must be `NOLOGIN NOBYPASSRLS`, not owners of protected relations.
- `13000`: ability to install triggers on `instance_nodes` and alter/attach a trigger to `instance_logs`. `14000` needs policy authority on `storage.objects`; `14500` creates an index on `public.assets`.
- `14600`: grantability of the dedicated roles to `authenticator`, managed Storage policy-owner authority **and** support for the erasure trigger. `TRIGGER` alone cannot install a policy. Confirm the effective RPC/table ACLs after role switching. Do not skip the object-retirement trigger.
- `23000`/`25000`: authority to replace the existing workspace/screen/command functions and transfer the two reader functions. Inherited privileges do not by themselves permit `ALTER FUNCTION ... OWNER TO`. Check that temporary schema `CREATE` rights are removed and guard triggers are enabled after installation.
- Rehearse the matching web upload adapter (including the final user RPC), actual Storage generation/owner semantics and two-user revocation before enabling uploads. Nothing here reactivates background processing.
