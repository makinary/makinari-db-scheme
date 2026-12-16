# Finder selected-person lists — migrations applied

## Target and scope

Applied exactly these four forward migrations to linked Makinari
(`rnjgeloamtszdjplmqxy`) at **2026-11-17 21:28:43 UTC**, with explicit approval
and this repository's ignored credentials over validated session-pooler TLS:

- `20261117220000_finder_selected_list_members.sql`
- `20261117221000_icp_selected_people_consumption.sql`
- `20261117221100_icp_selected_people_dispatch.sql`
- `20261117221200_icp_selected_people_claim_payload.sql`

All four complete migrations and exact-source history entries committed in one
transaction. Five-second lock and ninety-second statement limits were used.
Deployment and dispatcher advisory locks serialized migration/reservation work;
the list table and migration history were locked during the schema change.
No other pending migration was replayed or marked applied.

## Preflight and verification

Installed `reserve_icp_dispatch` and `begin_icp_dispatch` bodies matched the
reviewed existing Workflows baseline. All prerequisite function bodies, owners
and ACLs were rechecked inside the deployment transaction. Canonical, API and
web migration copies are byte-identical; Workflows copies of the three worker
migrations also match. Before application, all 87 API Finder regressions and
30 targeted membership/worker SQL regressions passed offline.

Independent post-commit reads verified:

- Four history entries, each present once with its exact SQL source.
- Membership and private request-receipt tables have RLS enabled.
- Authenticated users cannot directly insert/update/delete membership or read
  private receipts; mutations use authenticated ownership-checked RPCs.
- Worker RPCs are executable by service role, not anonymous/authenticated roles.
- The new progress guard protects selected counters and search-exhaustion state.
- Existing function owners, ACLs and configuration are preserved, as are all
  existing list/dispatcher policies and dispatcher configuration.
- All **46 existing lists** retained their complete original values, excluding
  the two new defaulted fields. No attribution, cursor or status was rewritten.
- Membership and request-receipt tables contain **zero rows**. No user selection,
  dispatch reservation, provider request or enrichment was performed.
- The affected assigned-only member still sees no unattributed historical lists;
  self-attributed access is allowed and unknown creators are denied.

Security advisors were checked after application. The private receipt table is
reported as RLS-enabled without policies; this is intentional default-deny because
all browser/service table grants are revoked and only guarded definer RPCs use it.
Authenticated execution notices for the two mutation RPCs are also intentional;
they independently enforce actor, ownership, capabilities, location and replay
checks. Other project-wide findings were not remediated in this scope. See the
[Supabase database-linter guidance](https://supabase.com/docs/guides/database/database-linter).

## Rollout limits

This applies database schema only. Matching web, API and Workflows code still
requires coordinated deployment. Do not admit selected-only lists to legacy
workers: those workers do not consume the new membership queue. Background
dispatch was already enabled and remains unchanged; no schedules were created,
paused or resumed.

No existing list was restarted and no provider exhaustion was inferred for
historical completed searches. Append preserves search cursors; an old completed
search may resume its next page after membership processing if exhaustion had
never been recorded. Selected-only lists must never run provider role search.

Private SQL, logs and sanitized receipt remain in ignored
`.exports/finder-selected-lists-20261117/`. No credentials or customer identifiers
are included in tracked evidence. Fresh-install bootstrap packaging is unchanged
and must receive a separately reviewed upgrade update before claiming fresh-QA
coverage. No Git commit/push or application deployment was performed.