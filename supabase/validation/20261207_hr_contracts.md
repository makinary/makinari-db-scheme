# HR contract register — shared Makinari

Applied only `20261207011300_hr_contracts.sql` to Makinari (`rnjgeloamtszdjplmqxy`) after a rollback rehearsal over certificate-verified session-pooler TLS. The SQL and its exact-source migration history were committed together. An independent read-only connection at 22:57:07 UTC on 2026-12-07 verified the history digest and both `SECURITY DEFINER` RPCs: `authenticated` can execute them; `anon` and `service_role` cannot. Both RPCs still enforce the existing payroll-owner scope during execution.

SHA-256: `7e0613add7e804ad17f3731c6eda870ff615af21372b4ab8c4cc97b0eaa65af1`.

The migration creates functions only; it does not create or change any employee contracts or payroll runs. No web deployment, bootstrap rebuild, commit, or push was performed.