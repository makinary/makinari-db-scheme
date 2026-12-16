# Dynamic payroll and outstanding workforce upgrades — shared Makinari

Target: `rnjgeloamtszdjplmqxy` (Makinari). Rehearsed with rollback, then committed the 12 canonical migrations and their exact SQL sources in one transaction over certificate-verified session-pooler TLS. An independent read-only connection verified all 12 SHA-256 hashes at 22:00:32 UTC on 2026-12-07. History grew from 252 to 264 entries. No application deployment, payroll run, payslip or journal creation was performed.

| Migration | SHA-256 |
|---|---|
| `20261205010000_expense_payables.sql` | `e0e68e5253495c0582e6665a47b3bf35bfd315ad89b9f8ab98dc34674b1505d3` |
| `20261207010100_attendance_manual_punch.sql` | `d1a68a62ecd7c26bc41ab4f70a43dc55400b13d514edc85a989aa442a406d7f2` |
| `20261207010200_attendance_admin_correction.sql` | `f7bc57de1137558c97eab994622d0d13ffbad79838369124cf31c757f667d072` |
| `20261207010300_employee_detail.sql` | `a736f15b531e65e3b57ae4f9b164130a234fcf063d11fa09bd311da3d67fc266` |
| `20261207010400_employee_attendance_history.sql` | `d599ef07f2cb02566106969d4b55413a54bd3c46255c795fabebef43cf4ef6b3` |
| `20261207010500_hr_employee_personal_details.sql` | `20d890c70f46d9e61051c23563bf4bdd3381a93fbccd7d35564e1b6b69aa8150` |
| `20261207010600_payroll_run_history.sql` | `28b684e620b4e124abc9b9795462dfbcf1d2fc148639720118fec8b44f2b2a9b` |
| `20261207010700_payroll_history_period_filter.sql` | `fe74be38df987d0b4d4dcad38ee2c806fc2613acfd133bc991becb57e67ad1a5` |
| `20261207010800_payroll_history_totals.sql` | `c149d21f342b290372deca69fd291ff89efb1f306120ca93f3bfcd32d324e673` |
| `20261207010900_payroll_dynamic_periods.sql` | `60ab14e3e0366c92edec367f321b1d0a28be5b51322c5e0791fed401c20ad829` |
| `20261207011000_payroll_period_guards.sql` | `f6590cc7c817d6857c824394500333be738782b2b206b1dc60cf2a93072cf37d` |
| `20261207011100_payroll_employee_earnings.sql` | `34a90fe662f0f779e907ee4718b54f3b77e948c147148bce20241d36ba057567` |

Verified the validated period-end constraint, payroll owner RPC grants, disabled direct browser access to private earnings, RLS, the private HR detail table and the expense settlement RPC. Zero payroll runs existed before the change; zero runs and slips were present after verification. The Supabase critical health check completed without findings. This is not a browser or security audit.

Six older canonical filenames are absent under their local version numbers. Do not repair history or replay them as a batch. The instance pending-work table, POS cancellation RPC and late-payment workspace licensing table already exist. Connector creation defaults require review against the newer provider-direct policies; retiring the legacy Ask function requires verifying the live callers. The separate email ownership transfer migration revokes service-role execution on the current transfer RPC and requires a coordinated release. Historical web-only scripts are not the canonical pending queue.
