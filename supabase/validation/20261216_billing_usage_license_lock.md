# Billing usage and license contention — applied to Makinari

Makinari (`rnjgeloamtszdjplmqxy`) acknowledged the commit of [20261216023000_billing_usage_license_lock.sql](../migrations/20261216023000_billing_usage_license_lock.sql) on **2026-12-16 at 04:31:28 UTC**. Only this migration was applied, using the canonical repository's PostgreSQL credentials and the project-linked session pooler with certificate and hostname verification.

The version was absent before installation; the five original function bodies matched the reviewed baselines and both original billing triggers were enabled. The DDL, in-transaction catalog checks and insertion of the exact source into migration history committed together.

At **04:31:39 UTC**, a new connection verified all five expected function bodies, unchanged function OIDs, owners, ACLs and security configuration, and the enabled BEFORE and AFTER triggers. At **04:31:40 UTC**, a separate project-scoped read confirmed version `20261216023000`, name `billing_usage_license_lock` and exact stored source SHA-256 `c98fcec55a1a54b83cb26f88faba32356c29e47744cc1af6ea8b48e304f8ce6b`, matching the canonical and market-fit files.

No customer charge, balance adjustment, batch replay, API release or worker deployment was performed. The per-site generation limit and application retry changes require their respective deployments; production campaign throughput was not tested by this migration.