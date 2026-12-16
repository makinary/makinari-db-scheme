# Single Ask host policy — shared Makinari

Only [20261123165000_connector_ask_host_policy.sql](../migrations/20261123165000_connector_ask_host_policy.sql) was applied to **Makinari** on **2026-11-23 at 12:35 UTC**, after verifying the compatible deployments were active on `backend.makinari.com` (`dpl_CyJtaeAEZSvA9RWRDhiyXnSMsvth`) and `app.makinari.com` (`dpl_DEMDNZcai1SXrcYb3QMgd6njWNZD`).

- Source SHA-256: `ddd8d9348c3e11d36dd2ff8eaeff7cf6bbf39726673c2fa017ff05873e1a649a`. The API, web, and canonical copies matched, including the release snapshots.
- Used the canonical repository's ignored PostgreSQL credentials over the confirmed session pooler with TLS 1.3 and `sslmode=verify-full`. No credential values were recorded or deployed.
- The exact SQL was first rehearsed and rolled back. The commit transaction serialized migration history, recorded the exact source, notified PostgREST, and advanced the history from 174 to 175 entries. Independent PostgreSQL and Supabase reads verified the committed result.
- One explicit opt-out moved to the existing `assistant` host setting. The connection remains active, the checkbox remains off, and the historical audit entry is preserved. The migration did not grant execution or change the tool selection, legacy catalogue flag, or provider credentials. It confirmed that the obsolete separate mutation paths are no longer executable by the service role.
- The production status endpoints continued to require authentication. No signed-in browser save or external provider call was performed as part of the rollout.