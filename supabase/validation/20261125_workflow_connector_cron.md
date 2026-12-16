# Scheduled workflow connectors — shared Makinari

Only the following migrations were committed in one transaction on `rnjgeloamtszdjplmqxy`. The batch was rehearsed with rollback before application. Exact-source history and privileges were independently verified at **2026-11-25 21:36:48 UTC** using the linked TLS session pooler. PostgREST was notified to reload the schema.

| Source | SHA-256 |
|---|---|
| `20261125210000_workflow_task_connector_reference.sql` | `40287d8de6320d365f68e42a16b4ddc22161f0c4a58d8404fe693ad64d0e9953` |
| `20261125211000_workflow_connector_authority.sql` | `fbd5f3766ee22615ae54bc04bf720dab85bdacb481a4bb5258126e192bbfa343` |
| `20261125212000_workflow_connector_rpc.sql` | `5cbb2e52b3a85809815dcc1f7d17ce801159a6139eacd6fe9d61ab0de5f441fb` |
| `20261125223000_connector_creation_direct_host.sql` | `27a0443daf78dba3abb55873606f9f5446629dc476ff2b8129e15cb578e2141e` |
| `20261125230000_workflow_connector_queue_reservations.sql` | `c972ae9a8486ec07c79e19a77a44e9cdde953205eafea1f4a2154e1eadbcb551` |
| `20261125231000_workflow_connector_descriptor_guard.sql` | `06c0eb5124bcacec349782310629ca8acd79d12b07b376673ca32e29211c92b2` |

Verification: 12 public workflow connector RPCs executable by service_role and not by authenticated or anon; all three private/gate tables have RLS and no browser SELECT. Publications: 0; jobs: 0. The verified-connection creation function changed only its initial host list. The installed project-binding finalizer and its catalog_reads default (false) were preserved; no account policies were backfilled. 24 focused disposable PostgreSQL tests passed. No application or worker rollout, cron activation, or external provider acceptance was performed.
