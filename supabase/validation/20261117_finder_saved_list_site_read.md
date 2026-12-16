# Finder saved-list site read — applied

**Superseded for ownership enforcement:** the site-only read rule did not respect
assigned-only members. The forward correction was applied at 20:19:58 UTC; see
[Finder list ownership](20261117_finder_list_ownership.md). The earlier eight-list
visibility result below is historical, not the current restricted-member contract.

Applied `20261117120000_finder_saved_list_site_read.sql` to Makinari
(`rnjgeloamtszdjplmqxy`) at **2026-11-17 20:09:41 UTC**, using the repository's
ignored PostgreSQL credentials and validated session pooler over TLS.

Only the reviewed migration and its exact-source history entry were committed,
in one transaction with five-second lock and ninety-second statement limits.
The history contains exactly one matching entry. Both new SELECT policies are
installed and the old segment-dependent SELECT policy is absent. Existing write,
location, anonymous and service-role policies, table grants and RLS are unchanged.
Canonical and web migration files are byte-identical.

Independent read-only verification under the affected member's authenticated
database identity changed visible site lists from **0 to 8**, with **0 foreign
site lists** visible. No business rows were written and no enrichment was started.
Child-table RLS can hide segment associations; authenticated child-query counts
are not evidence that every visible list lacks a segment.

All 13 disposable PostgreSQL regression tests passed before application, covering
authorized access, foreign-site denial, inactive/suspended identities, anonymous
denial, location restrictions, repeat application and preservation of write guards.

Private SQL, logs and receipt remain in `.exports/finder-saved-list-20261117/`.
No credentials or customer identifiers are included in tracked evidence.

Post-application security advisors returned project-wide notices, including
authenticated execution of the existing authorization helper `public.user_can`.
That helper's execution grant is required by the reviewed SELECT policies and
was not changed. Other advisor findings were not remediated in this scope; see
the [database linter guidance](https://supabase.com/docs/guides/database/database-linter).

The web changes for visible action labels and the correct top-level `name` field
remain undeployed. New list-management buttons are not implemented. No commit,
push, application deployment or bootstrap replay was performed. The fresh-install
bootstrap package has not been updated by this targeted production application.