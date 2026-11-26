# Workspace license projection and emergency grace

Applied to shared Makinari (`rnjgeloamtszdjplmqxy`), independently verified at
22:34:31 UTC on November 26, 2026. Only these two versions were applied:

| Version | Name | Exact-source SHA-256 |
| --- | --- | --- |
| 20261126211000 | project_temporary_workspace_license | ee31638896c0240e4319fe632347bd154850721349b285c957bc2a66fcfcd1cf |
| 20261126220000 | emergency_workspace_license | 61e40d1322b38398c220ab2887f8b09cdd24b0a3e9df90651f3c8a02cb864117 |

31 local PostgreSQL tests passed. The existing opt-in license prerequisite was
already installed and its effective-plan body matched the expected source. The
canonical copy was retained without replaying it or rewriting its history.
Both migrations and their history inserts were rehearsed with rollback, then
committed together over a verify-full TLS session. Independent reads confirmed
the exact hashes, enabled RLS, authenticated-only grant RPC (no anonymous or
service role execution), and an empty emergency grant ledger. No grace was
requested, no financial data was updated, and no application was deployed.