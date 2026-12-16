# Database repository operations

These are reference commands, not authorization to change a remote project.
Confirm the target, review pending files and obtain explicit approval before
remote SQL, migration application, schema pulls or publication. Never apply all
pending migrations to deploy one reviewed correction.

## Prerequisites

- Node.js (for Supabase CLI)
- A Supabase project ([dashboard](https://supabase.com/dashboard))

## Initial setup (one-time)

This repo already has `supabase init` applied. Use **npx** so you don't need a global install.

### 1. Login to Supabase CLI (opens browser)

```bash
npx supabase login
```

### 2. Link to your remote project

Get your **Project ref** from Supabase Dashboard → Project Settings → General.

```bash
npx supabase link --project-ref <PROJECT_REF>
```

### 3. Pull remote schema into migrations

This generates a migration SQL file with tables, FKs, indexes, constraints, enums, functions, and RLS policies. `jsonb` columns stay as `jsonb` in SQL.

```bash
npx supabase db pull
```

### 4. (Optional) Generate TypeScript types for your app

```bash
npx supabase gen types typescript --linked > supabase/types.ts
```

> **Alternative:** Install globally with `npm i -g supabase` and run the same commands without `npx`.

Commit `supabase/types.ts` or regenerate in CI when the schema changes.

## Repo layout after setup

- `supabase/migrations/` – SQL migrations (source of truth; use `supabase db pull` to sync from remote).
- `supabase/config.toml` – Local Supabase config (optional overrides).
- `supabase/types.ts` – Generated TS types (optional, from step 4).

## Refreshing the schema from Supabase

When the remote DB changes (e.g. via Dashboard or another tool), pull again:

```bash
npx supabase db pull
```

Then commit the new migration when publication is approved. To refresh types:

```bash
npx supabase gen types typescript --linked > supabase/types.ts
```

## RLS, triggers, extensions, grants

If you use RLS policies, triggers, Postgres extensions, or custom grants,
`supabase db pull` should capture them. Review generated SQL privately: function
and trigger definitions can contain embedded credentials and must not be
committed verbatim without inspection.

- Inspect the generated migration under `supabase/migrations/`.
- Add reviewed forward migrations for missing schema objects; never edit applied
  migrations or replay the fresh-QA bootstrap on an existing database.
- Record the exact target, source hash, application time and independent
  verification in `supabase/validation/`.