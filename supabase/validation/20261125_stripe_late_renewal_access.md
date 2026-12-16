# Stripe late renewal access — Makinari

Applied only `20261125200000_stripe_late_renewal_access.sql` to `rnjgeloamtszdjplmqxy` on November 25, 2026. Independently verified at 20:31:45 UTC. Exact source SHA-256: `80856a3e04d32533f16a6c6ba1aae6cc806cd80406bb3f5f0da9c723a04132e0`.

The 11 focused disposable PostgreSQL tests passed before application. The target session pooler was verified with TLS 1.3 and `sslmode=verify-full`. The migration and exact-source history insert were rehearsed with rollback, then committed together. The database notified PostgREST to reload its schema. Independent catalog checks verified the history hash, RLS on both new tables, and execution by `service_role` but neither browser role for all four service RPCs.

Schema only: no historical invoice replay, payment, access grant, Stripe configuration change or application deployment was performed. Recovery requires the coordinated application and reversal event delivery described in the web repository's Stripe invoice recovery guide.