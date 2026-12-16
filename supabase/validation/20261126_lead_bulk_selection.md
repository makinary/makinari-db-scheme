# Lead bulk selection — applied to Makinari

- **Target:** Makinari (`rnjgeloamtszdjplmqxy`), via the linked session pooler with TLS hostname and CA verification (`verify-full`).
- **Commit acknowledged:** 2026-11-26 22:22:49 UTC.

| Migration | SHA-256 verified against remote history |
| --- | --- |
| [20261123181000](../migrations/20261123181000_assistant_lead_bulk_selection_index.sql) | `5087be01e7e693fdc8553f75cab5c5e865a360b8d2a5987bdd1f12c03d9f7ee9` |
| [20261123181100](../migrations/20261123181100_assistant_lead_bulk_selection_review.sql) | `8786f1044e6475346fe93411db89aa6d2ae02909a7b826a0e97e0b4182e3b461` |

The production worker called `assistant_lead_job_select_tick()` every minute,
but the database had only the base lead-bulk migration. The two pending files
were copied byte for byte from the API repository. Its 21 isolated PostgreSQL
integration tests passed before application.

The cursor index was built concurrently outside a transaction and verified before
the selection/review migration committed with its history entry and a PostgREST
schema reload notification. Independent database verification confirmed the
exact history hashes, both indexes valid and ready, and selection RPC execution
granted to `service_role` but not to `anon` or `authenticated`. The job table was
empty before and after application. No unrelated migration, API deployment, or
manual invocation of the mutating worker was performed.

The first scheduled production run after the change returned HTTP 200 at
22:23:24 UTC. The public status API reported `lead-bulk` as `up`; the cron group
remained `degraded` solely due to `sandbox-housekeeping`. The empty queue means
this confirms worker availability, not execution of a customer batch.