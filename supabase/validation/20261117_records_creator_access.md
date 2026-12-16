# Record creator access — applied

Applied `20261117210000_records_creator_access.sql` to linked Makinari
(`rnjgeloamtszdjplmqxy`) at **2026-11-17 21:01:37 UTC** with explicit approval
and credentials from ignored `.env.local`. Only this migration was executed;
unrelated pending migrations were not replayed.

The session pooler was checked against the linked project. Transport required
TLS (`sslmode=require`) and the server reported an SSL session. Full certificate
verification failed with the locally available CA bundles, so this is encrypted
transport evidence, not a claim of successfully CA-verified TLS.

## Root cause and correction

The affected member had active licensed membership, insert/select capability,
four readable categories and no location restriction. Old RLS denied empty
relations because the actor's UUID was required in the relation JSON. Records
had no creator attribution.

New rows receive `created_by_user_id` from `auth.uid()` without changing the
existing Server Action or expanding column-level grants. The immutable trigger
rejects forged browser attribution and later creator changes. Assigned-only
members can access their own rows or exact top-level UUID relation assignments;
JSON keys and UUID substrings are not assignments. Each operation still requires
its existing `user_can` capability and location/trash guards.

## Verification

The migration and exact-source history entry committed atomically with a
five-second lock limit and ninety-second statement limit. Under the table lock:

- Full original JSON rows were compared, excluding only the new creator column.
- All 25 original records remained unchanged and unattributed.
- Unrelated record/category policies were compared and preserved.
- Browser INSERT/UPDATE privileges on creator attribution remained denied.

An independent connection verified at **21:01:54 UTC**:

- Exactly one matching history entry with the complete source.
- Four restrictive ownership policies, enabled creator trigger and `auth.uid()` default.
- Self-attributed empty records allowed for the affected authenticated member.
- Foreign/unknown creators and foreign sites denied.
- Four categories still readable and no location restriction.

All **54 focused Jest tests** passed, including actual disposable PostgreSQL
creation/read/update/delete, historical preservation, grants, forged attribution,
service-role behavior, location/trash denial and related action/diagram regressions.
No production record was inserted for testing; these remote checks are read-only
policy checks, not a completed browser create journey.

Private SQL and logs are in ignored `.exports/records-creator-20261117/`.
Historical creators were not inferred. Service-role producers must supply a
verified creator on insert when needed; later creator changes are immutable.
No commit, push, application deployment, baseline replay or bootstrap update.