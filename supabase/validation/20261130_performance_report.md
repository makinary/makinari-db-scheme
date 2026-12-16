# Performance report aggregation — applied

Applied only `20261130190000_aggregate_performance_report.sql` to shared Makinari
(`rnjgeloamtszdjplmqxy`) after explicit user approval, committed at **2026-11-30
18:16:48.211233 UTC**. Credentials came from this repository's ignored
`.env.local`; the linked project and session-pooler username were checked before
execution. Transport used mandatory TLS (`sslmode=require`), verified through
`pg_stat_ssl`; certificate hostname verification was not claimed.

Source SHA-256, identical in the canonical and market-fit copies:
`26c8c0b64ffe4f468b59876eb83dd070ae72f8c60c7e153f4623c0160d0580a6`.

## Application

- Preflight: no existing version, function or index; zero active other client
  queries, blocked sessions or client transactions older than 30 seconds.
- The migration created the site/date conversation index and the stable,
  security-invoker aggregate RPC with fixed search path and UTC timezone.
- DDL and initial history insertion committed together, with a two-second lock
  acquisition limit, 30-second statement limit and an advisory migration guard.
- A PostgREST schema reload notification was issued in the transaction.
- No unrelated pending migration, table policy, business data mutation,
  application deployment, Git publication or bootstrap replay was performed.

The initial history string had four dollar delimiters collapsed by JavaScript
replacement-string expansion; the executed DDL was unaffected. Independent
hash verification detected this immediately. A guarded, separate metadata-only
transaction restored the exact source in the single history entry without
replaying DDL. Final independent verification matched the source SHA-256 and
the installed function body exactly.

## Verification

At **18:17:57 UTC**, exact source and function body matched; no ungranted locks
remained. The new index was ready/valid with `(site_id, created_at)`. `anon` and
`authenticated` could not execute the function; `service_role` could. Function
metadata retained `STABLE`, `SECURITY INVOKER`, empty search path and UTC.
The Supabase health check completed with no warning issues.

Read-only service-role SQL probes of the Makinari November 1–30 report ran with
an eight-second statement timeout:

| Measurement | Result |
| --- | --- |
| First measured execution | 6,004.701 ms; 2,029 shared blocks read |
| Later warm execution | 33.627 ms; zero shared blocks read |
| Response shape | 30 UTC days; seven current and seven previous counts |
| Aggregate response size | 3,855 bytes |

No customer messages or report values were exported. These isolated measurements
do not establish concurrent-load performance, a cold-cache SLA or deployed
browser latency. The first read remains near the API's eight-second database
budget; observe cold-cache I/O after deployment.

The 19 disposable PostgreSQL regression tests passed again before application.
The matching web application code still requires deployment to replace the old
nested queries with this shared RPC. The index is already available to existing
queries. Preserve this applied migration; future changes must be forward-only.