# Canvas video uploads and migration inventory — shared Makinari

Only `20261214220000_canvas_workspace_videos.sql` was approved and installed on project `rnjgeloamtszdjplmqxy`. Before installation, two upload attempts reached the video metadata RPC and received HTTP 404; at least one private Storage write had already succeeded. Do not re-upload under a new key solely because the previous receipt was unconfirmed.

## Installation and verification (UTC)

- The canonical and web sources matched byte for byte (SHA-256 `e6a38561ed244ea3dd907847cdc2a52ac727c751d3a3ab8589e202e82793e74a`). Both the history entry and the function were absent. The installed metadata reader was owned by `canvas_source_reader` with RLS enabled and without bypass privileges.
- A rehearsal over certificate- and hostname-verified session-pooler TLS rolled back cleanly. The same single migration and exact-source history entry committed together at **2026-12-15 00:00:47 UTC**. No other migration, history repair, business DML, Storage upload, or application deployment was performed.
- Independent verification at **00:01:04 UTC** found exactly one matching history row, the expected function body hash (`d41ea574474de50eede456d9037a0a968216db6e442efd192280060c47674f19`), and the expected execution grants: `authenticated` allowed; `anon`, `service_role`, attester and worker denied. An authenticated SQL role without user identity got no metadata. The anonymous Data API check returned the expected permission denial (`401`, SQLSTATE `42501`), not a missing RPC. This establishes API visibility, not upload success for a specific user. The critical security check completed without findings.
- 61 focused local Jest tests passed (upload, import, playback and disposable PostgreSQL). No signed-in customer upload was used for verification. Retry the pending tile with its original operation key if it is still open; otherwise check the library for the existing copy first.

## What is not installed?

This section records the 00:01 UTC snapshot. See the [subsequent four-migration rollout and remaining gates](20261215_reviewed_application_migrations.md) before using it for operational decisions.

The post-commit shared ledger had 299 rows. Of the 269 SQL files in the canonical working tree, **244** matched exact stored source, **20** matched version and name without an exact single-source hash (17 not stored as a single statement; 3 single-statement procurement hashes differ), and **5** had no matching ledger entry. All **18** canonical migrations named `canvas_*` matched exact source. All three Dec 14 assistant plan migrations also matched. The ledger alone is not a queue to replay.

| Canonical version without an entry | Current evidence and disposition |
| --- | --- |
| `20260905180000_create_instance_pending_work` | Table and expected index exist. Do not replay the historical authorization policy. Reconcile evidence, not business data. |
| `20261027190000_pos_checkout_cancel` | The installed cancellation RPC body matches the local source byte for byte. This does not certify every historical statement. Do not recreate. |
| `20261121012000_connector_creation_catalog_reads` | Installed finalizer does not set `catalog_reads`, but now includes the `direct` host. The old file would overwrite that newer behavior. If this default is wanted, use a reviewed forward change. |
| `20261123171000_retire_connector_direct_accounts_v2` | Legacy RPC still exists. Drop only after proving no deployed API or worker still calls it. |
| `20261126210000_opt_in_late_payment_workspace_license` | Table and both guard functions exist. The [license rollout](20261126_workspace_license_projection_and_grace.md) verified the already-installed prerequisite; do not replay. |

### Confirmed missing objects outside the canonical repository

| Repository / version | Finding | Next step |
| --- | --- | --- |
| market-fit `20261117010000_subscription_currency` | Override column, invoice trigger and its function absent. | Review subscription/invoice writers before a billing rollout. |
| market-fit `20261120232000_records_lock_concurrency` and `20261207231000_records_bulk_trash` | Required lock fence and bulk restore RPC absent. | **Blocked**: the lock candidate failed scalability and concurrent-writer review. Do not apply it or the dependent bulk-trash SQL unchanged. |
| market-fit `20261120233000_agent_supervisor_integrity` | Hierarchy guard function and installation marker absent. Its version already belongs to `assistant_lead_bulk_operations`. | Review the guard under a new unique version before enabling hierarchy writes. |
| API `20261126220000_read_zavu_inbound_binding` | Inbound binding RPC and index absent. Its version already belongs to `emergency_workspace_license`. | Use a new reviewed version, not a history repair. |
| API `20261207020000_hr_mcp_bridge` | Preview table and dispatch RPC absent. | Coordinate with HR permissions, private draft expiry and the API release. |
| API `20261213010000_assistant_technical_support` | Requests table and receipt RPC absent. | Review and coordinate with the API consumer. |

Workflows `20261208010000_outreach_daily_reservation_index` has no matching ledger version, but its index is valid and ready, with the expected keys and partial predicate. Do not rebuild it merely to obtain a history row.

### Full inventory and limits

The [history exceptions inventory](20261215_migration_history_exceptions.tsv) lists every local file without a matching history entry, each local/remote version-name collision, and each canonical version/name that was not verified byte for byte. Compared the `supabase/migrations/*.sql` working trees of `makinari-db-scheme`, `market-fit`, `API`, and `Workflows`; these repositories overlap and include historical migrations for other targets. No other project, bootstrap directory or unrelated repository was treated as part of the Makinari deployment queue.

| Repository | Exact single-source hash | Version + name only | Unmatched | Version collision |
| --- | ---: | ---: | ---: | ---: |
| makinari-db-scheme | 244 | 20 | 5 | 0 |
| market-fit | 203 | 19 | 138 | 1 |
| API | 110 | 18 | 151 | 1 |
| Workflows | 5 | 0 | 16 | 0 |

`unmatched` means no ledger match by version, exact stored source or name; it does **not** prove the SQL was never executed. The inventory annotates older exact-source matches to the historical October reconciliation audit; these are dated findings, not new verification. Table or RPC existence alone does not certify grants, bodies or backfills. Do not run a blanket `db push`, repair the ledger, replay snapshots, or execute the listed files as a batch.