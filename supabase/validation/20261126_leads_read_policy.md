# Leads read policy — applied

Applied only `20261123183000_bound_leads_rls_membership.sql` to shared Makinari
(`rnjgeloamtszdjplmqxy`) on November 26, 2026 at **19:25:30 UTC**, following explicit
repair approval. SHA-256 of the unchanged canonical/web migration:
`9436f65e60686a797f5bbe440dcd061b571a59e993d66c8befa9939999a788d3`.

The preflight policy hash matched the migration's audited baseline. Session-pooler
transport used TLS 1.3 with certificate and hostname verification. Initial attempts
rolled back during a diagnostic temporary-table join; policy and history absence
were verified before retry. Using a scalar actor parameter removed that diagnostic
query problem. A subsequent policy rehearsal rolled back successfully.

The policy and exact-source migration history committed atomically. Before commit,
authenticated reads compared the restricted member's exact visible IDs and the
owner's visible IDs with expected sets. No permission broadening was accepted.
Independent verification confirmed one exact-source history entry, the collaborator
role, no unexpected visible leads, and unchanged location/anonymous restrictions.

One production authenticated list/company-join measurement took 90.432 ms; the
exact count took 24.180 ms. These are SQL measurements, not browser timing. Browser
confirmation in the affected session and sustained timeout monitoring remain open.

Local validation: six focused Jest suites, 34 passing tests, including socket-only
PostgreSQL and a sparse assigned-only case with synthetic data. Targeted ESLint
passed. The security advisor was queried; its broad existing-schema findings were
not remediated by this policy-only change. No clean whole-project audit is claimed.

No business DML, member/license change, index, other migration, bootstrap replay,
Git publication or application deployment was performed. Do not replay the applied
migration; any rollback must be a separately reviewed forward correction.