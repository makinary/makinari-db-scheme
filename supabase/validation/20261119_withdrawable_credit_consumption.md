# Withdrawable credit consumption — applied

Applied only the following forward migrations to linked Makinari
(`rnjgeloamtszdjplmqxy`) at **2026-11-19 00:28:11 UTC**, with explicit approval:

| Version | Migration | SHA-256 of exact canonical/API source |
| --- | --- | --- |
| `20261118230000` | `withdrawable_credit_consumption` | `c9066dff6edb6a58001793ce896037d8a7e8b9d48407ba6b7758e2d05df70dd9` |
| `20261118230001` | `withdrawable_credit_reservations` | `080a52bbb6414b89ebfce74afa4f095ea5373dedb7eedd1864fdba0c4e871484` |
| `20261118230002` | `withdrawable_execution_admission` | `f04408823d4041ea5127f9e3bd1d273ccbd27bdc13f51a022f3bcb9bd17b7f61` |

Credentials were read only at runtime from ignored `.env.local`, passed through
the child process environment, and were not printed, exported or committed.
The linked project, direct/session-pooler configuration and database target marker
were checked before any mutation. Both execution and independent verification
reported TLS sessions. This is encrypted-transport evidence, not a claim of
successful CA-verified TLS (`sslmode=require` follows the existing local setup).

## Root cause and installed correction

The five-argument tool debit and image/model holds ignored `account_balance`,
despite commerce consumption and the navigation widget recognizing it. Funding
prechecks in sandbox registration, scheduler candidates/locked rechecks, economic
recovery and command diagnostics likewise looked only at regular credits.

The installed contract consumes current trial, plan, protected historical and
purchased credits first, then withdrawable funds. Stored `credits_available`
remains the regular-bucket aggregate. Wallet-funded reservations immediately
remove the held wallet amount and return only the unused tail to `account_balance`.
Existing holds default to zero wallet provenance; historical funding is not guessed.
Negative wallets offset available credits; malformed/nonfinite balances fail closed.
Paid subscription eligibility and licensing are not granted by wallet funding.

Both `deduct_credits` signatures now share one classified debit and one ledger
entry. Existing `remaining` and numeric return meanings remain regular-credit
balances. The JSON overload additionally exposes wallet and combined availability.
The scheduler/diagnostic patch checks the exact reviewed source bodies before
replacement and retains ownership, scope, quiescence, dependency, trusted recovery
minimum, lease and concurrency guards. No new candidate debit/renewal is added.

## Atomic application and historical preservation

The first attempt failed to acquire an immediate exclusive lock on `billing` and
rolled back **before any DDL or history change**. An independent read confirmed
zero new history rows/columns and an unchanged affected wallet. No session was killed.

The successful attempt used the existing reviewed-deployment advisory fence,
an exclusive migration-history lock, write-blocking `SHARE ROW EXCLUSIVE` locks
on billing and the financial ledger (allowing ordinary reads), and immediate
`ACCESS EXCLUSIVE` locks on both small reservation tables. Five-second lock,
ninety-second statement and idle-in-transaction limits remained enabled.

Within one transaction, the complete three migration bodies and exact original
file sources in `schema_migrations.statements` were applied and verified. Original
rows and security metadata were compared before commit:

- **66 complete billing rows:** unchanged, including wallet, buckets and counters.
- **264 image reservations:** unchanged apart from the new zero wallet source.
- **436 model reservations:** unchanged apart from the new zero wallet source.
- **108,136 credit ledger rows:** unchanged; no additional financial entry created.
- All affected function OIDs, owners, ACLs, SECURITY DEFINER flags and configuration
  were retained, including recovery's `lock_timeout=50ms`.
- Financial table RLS/ACLs and all original trigger definitions/enabled states
  were retained. Payout `deduct_balance` remains unchanged.
- All three migration versions occur once and contain the exact full source.

Two already-pending image outcomes remain existing receipts. They were not
replayed, refunded or inferred as new work during installation.

## Independent verification

A new credential-backed connection verified at **2026-11-19 00:28:59 UTC**:

- All three exact-source history records and all **10 changed functions** match
  their expected body/hash or reviewed narrow patch.
- Both reservation `account_balance_spent` columns are unconstrained `numeric`,
  `NOT NULL`, default zero. Both validated constraints include wallet source sums.
- No invalid regular-bucket aggregate or nonfinite financial balance was found.
- Debit/image service wrappers retain service-only execution; private model hold,
  private model/image finish, scheduler and recovery helpers remain denied to
  browser roles (and private helpers to service_role).
- The affected wallet remained **39.22**, with zero regular credits. Its database
  funding predicate is now true; no customer operation was invoked to test it.

Post-DDL [Supabase security advisors](https://supabase.com/docs/guides/database/database-linter)
were checked. They returned project-wide notices, including
[RLS enabled without browser policies](https://supabase.com/docs/guides/database/database-linter?lint=0008_rls_enabled_no_policy)
on service-only/private tables and function-exposure notices elsewhere. This
repair did not add browser execution grants or change reservation RLS; it does
not claim the entire project is free of unrelated advisory findings.

## Tests and rollout limits

Immediately before deployment, all four focused API SQL suites passed:
withdrawable consumption, reservations, execution admission and native PostgreSQL
concurrency. They include 12 direct-consumption scenarios, 33 reservation checks,
the original harness guard replay, and 29 concurrency checks proving 26 lock waits.
Earlier implementation validation passed 438 API, 143 web and 154 worker tests.
The unchanged fresh-QA validator and its nine regression cases also passed.

Private execution SQL, restricted logs and receipts are kept under ignored
`.exports/withdrawable-credits-20261118/`. No raw schema export or customer rows
were committed. All new canonical migration copies are byte-identical to API.

**Database application is complete; application rollout is not.** Deploy the
matching API and market-fit changes and update/restart Workflows to remove their
older application-side regular-credit-only checks. This is not a completed
customer browser/tool end-to-end verification. No provider charge, customer debit,
manual workflow resume, unrelated migration replay, commit or push was performed.

The fresh-QA bootstrap remains the existing **226 files / 80 canonical upgrades**;
the immutable capture/manifests were not changed as part of this targeted production
rollout. Packaging new canonical migrations for a fresh-QA replay is separate work.
After wallet-funded holds exist, do not revert to old finish functions: pause new
dispatch and use a forward correction while retaining wallet-aware settlement.