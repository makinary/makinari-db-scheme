# Retire manual connector project binding — shared Makinari

Only [20261123164000_retire_connector_project_binding.sql](../migrations/20261123164000_retire_connector_project_binding.sql) was applied to **Makinari** on **2026-11-23 at 12:15 UTC**, after verifying the compatible Vercel deployments were active on `backend.makinari.com` (API `ebb2bfd1`) and `app.makinari.com` (web `af9e7ad3b`).

- Source SHA-256: `f4cac67ab1af0c0c0854d6ac8f881564229665543d257798f845356381c88182`. The canonical, API, and web copies matched byte for byte.
- Used the canonical repository's ignored PostgreSQL credentials and confirmed project session pooler, with `sslmode=verify-full`, the Supabase CA, and TLS 1.3. No credentials were recorded.
- Rehearsed the DDL in a transaction and rolled it back. The committed transaction took the migration-history lock, used bounded timeouts, recorded the exact source, and notified PostgREST to reload. Migration history advanced from 173 to 174 entries.
- A fresh PostgreSQL session verified the recorded source and removal of `public.connector_bind_supabase_project` at **12:15:49 UTC**. An independent Supabase query corroborated the removal and the two enabled immutability triggers. The guard retained its OID, owner, permissions, and invoker mode.

No connector rows, grants, saved Ask policy, or provider credentials changed. The original report Robot's Supabase account still has Ask explicitly turned off. This migration does not authorize or reactivate it.