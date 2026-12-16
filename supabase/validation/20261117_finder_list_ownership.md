# Finder list ownership — corrective migration applied

Applied only `20261117203000_finder_list_ownership.sql` to linked Makinari
(`rnjgeloamtszdjplmqxy`) at **2026-11-17 20:19:58 UTC**, with explicit approval,
ignored local credentials and validated session-pooler TLS.

This corrects the earlier site-wide read migration, which did not honor
`site_members.restrict_to_assigned_only`. The new restrictive policies follow
Robots ownership: assigned-only active licensed members require their own
`icp_mining.user_id`; site owners/co-owners and unrestricted members retain
existing authorized access. All operations also require their `user_can` action.
Existing location, anonymous and service-role policies remain unchanged.

The migration adds nullable creator attribution, an authenticated default,
an immutable client-attribution trigger and ownership-aware unsegmented writes.
It revokes dangerous non-row table privileges from browser roles. It does not
infer historical creators from shared queries, segments or site ownership.

Verified independently after commit:

- Exactly one history entry contains the exact migration source.
- Five restrictive ownership policies and the attribution trigger are installed.
- The affected restricted member is allowed for self-attributed rows and denied
  for foreign or unknown creators.
- Eight existing site lists remain unattributed and are therefore hidden from
  that member; zero foreign-site lists are visible.
- Original list values are unchanged, verified with a complete-row hash excluding
  the newly added nullable column. No business DML or enrichment was performed.
- All original policies were compared and preserved inside the locked transaction.

Before application, 23 disposable PostgreSQL tests passed for ownership, forged
attribution, action checks, unsegmented writes, service-role behavior, historical
preservation and compatibility. The migration and history committed atomically
with five-second lock and ninety-second statement limits.

Final local validation: 362 web Finder tests and 52 API Finder tests passed;
web and API TypeScript checks passed. The API tests require the repository's
dedicated `jest.finder.config.js`; the default ESM runner does not support their
hoisted CommonJS mocks. Web ownership/proxy/cache files passed targeted ESLint.
API ESLint was unavailable locally; no new lint configuration was introduced.

Private SQL, logs and sanitized receipt remain in
`.exports/finder-list-ownership-20261117/`. No credentials or customer identifiers
are included here. Matching web/API changes require deployment: the old
service-role creation handler does not attribute its caller, so new lists from
that old handler remain hidden to assigned-only members. This is not a completed
production end-to-end save verification. Existing unattributed lists require
verified historical ownership before any separately approved assignment.

No Git commit/push, application deployment or fresh-install bootstrap update
was performed.