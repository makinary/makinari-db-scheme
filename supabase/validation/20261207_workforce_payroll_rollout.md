# Workforce and payroll migrations — shared Makinari

Verified on 2026-12-07 at 02:00 UTC on project `rnjgeloamtszdjplmqxy`. The 23 migrations below were rehearsed with ROLLBACK, then applied and recorded in one transaction over a certificate-verified TLS connection. A separate read-only transaction verified the exact source hashes and selected RLS and function privileges. A no-identity authenticated role did not receive attendance administration rights. Local regression run: 231 tests in 39 suites passed. No application deployment, provider activation, payroll processing or expense-payables migration was performed.

| Migration | SHA-256 |
|---|---|
| `20261205020000_attendance_people.sql` | `e444cb5a114ad915efdcfd36f0f77e24b67aa90a7aad26f4434f43b4d4f475d8` |
| `20261205020500_attendance_personal_sites.sql` | `4c2ee136bde58360f03cc4227b9f3c8967108babe796b4a3f360571cb4db2b72` |
| `20261205021000_attendance_clock.sql` | `2c3f8d523efcd1f9075e9c2452522a13580154bc81335181837dd33a7992334c` |
| `20261205021100_attendance_live.sql` | `cf4bd41ac0e696ea66ef05acae4c0bcb7d74b8db3e8d80a629a907b59967c765` |
| `20261205021200_attendance_policy.sql` | `30cefbdb8afd19ba03af25d5c5f897220d055b5febebeff8d1d1b8632909bef5` |
| `20261205021400_attendance_open_shifts.sql` | `bf6502bfa75be2f8923c9dea20e8c532689c24dadc21fa202b79ec2ac24c8110` |
| `20261205021500_attendance_timesheets.sql` | `6dee65ef341c79824eb47fcc3fd1865724abf7e712b77722c8054335d66a25ea` |
| `20261205021600_attendance_policy_timesheets.sql` | `901dda61dba89fa0c032e32a4978c33382f180149849995faccafa015dcede22` |
| `20261205022000_attendance_payroll.sql` | `370aae06c6bb3cfad3a0878697b7329906bbbcbeeb75bc319b44198e9f280b58` |
| `20261205022100_payroll_contract_templates.sql` | `3669e9bee3c2e3a40a7c846bf64f0dde65d4fe71d422af8dd79bb31b605ee53c` |
| `20261205022200_attendance_ordinary_review.sql` | `0a1c5cd6fcb62ca6a7bb885a523665809a4e26c9475cdeb191d1e0aee72e9ad9` |
| `20261205022500_attendance_payroll_cutoff.sql` | `1eef8674570b720dcfd47aa005a4a16379c18df900c77aca1462f478b93e3b05` |
| `20261205023000_hr_private.sql` | `a36254058f0c94768f4fbc103337be21d1ad97c4e1dda464f491b196f2f40343` |
| `20261205023500_attendance_billing_measurements.sql` | `4dc90c626708499bb8fdce429553720db4f955a54aed2e6322c9e1190b437479` |
| `20261205024000_payroll_open_obligations.sql` | `7c4a9c44b2b23d711ba6f491d22a61177f6d60054566e20933f25f0ee4bda8d0` |
| `20261205024500_payroll_accounting.sql` | `f957f49710b2ca55a4fafaf028b0f509b4a323ba5e47cc440fb0bd36cdd44882` |
| `20261205025000_hr_roster_preflight.sql` | `f6e5e1cdfe343c3789872e1bc027e797d496b3a93db69897fd74fe1e73091ac3` |
| `20261205030000_attendance_termination.sql` | `7a7cb416d0bfbd7815ec4a510aa6a539e4eeda7d9d5a954e5895abb61de1f8db` |
| `20261205030100_attendance_closed_time.sql` | `5aaef87ffffb155963de9731e70ef3e080bd235e0dcb43bb2c0bb592f66809a4` |
| `20261205030200_attendance_correction_queue.sql` | `8682f6a509902e0abe8420c77717a8baa5541489970320d81f1ffd2c13e1e415` |
| `20261205030300_attendance_late_approval_reconciliation.sql` | `bca44abb486a283f173c73737195f3cd869b4e78b68f71ff0de63328d780a2eb` |
| `20261205030400_attendance_org_directory.sql` | `be6f123890d1dc5241706aa404c0b74634c50553c2978b812ace3bc6c6e82cdc` |
| `20261207010000_accounting_report_payroll_scope.sql` | `bda7d11a1732dde9fc6fb0b60f9183e4a7d1a6030847ca64b1a865aea1062e21` |
