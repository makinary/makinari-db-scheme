# Reviewed application migrations — shared Makinari

Four follow-up migrations from the [Canvas incident inventory](20261215_canvas_workspace_videos.md) were applied to `rnjgeloamtszdjplmqxy` on **December 15, 2026 UTC**. The inventory TSV is a historical, pre-follow-up snapshot, not a deployment queue. No other target or unrelated history entry was modified.

| Version | Name | Commit acknowledged (UTC) | Exact-source SHA-256 |
| --- | --- | --- | --- |
| `20261117010000` | [subscription_currency](../migrations/20261117010000_subscription_currency.sql) | 00:14:18 | `4d6e6761272fe525b0860ba06d926ca89ee4670a90f6839ca642bcecd9de4b54` |
| `20261213010000` | [assistant_technical_support](../migrations/20261213010000_assistant_technical_support.sql) | 00:14:22 | `b53dbd4a5eace617d653e01cfe2348e8a0aca6d0f2a6d2a31e81c42df453a255` |
| `20261215001100` | [agent_supervisor_integrity](../migrations/20261215001100_agent_supervisor_integrity.sql) | 00:14:27 | `3da4872f611aa68b2b29d9ac7c33e0c394bc00d15fb36bbfefa9e09b7873a9a8` |
| `20261215001200` | [read_zavu_inbound_binding](../migrations/20261215001200_read_zavu_inbound_binding.sql) | 00:14:31 | `bd21ac9c6dc9c3b0b6f44417686134eb70433bb4c0796f543ec0a8e13d277aa9` |

## Consumers and boundaries

- The subscription detail action writes the override and selects the column even on amount/date edits. The renewal worker creates the associated order from the returned sale currency. The invoker trigger affects only **new** linked invoices with a visible, same-site override; the column has no default. Existing invoices and amounts were not rewritten or converted.
- The checked-out API's interactive assistant declares the technical support tool and writes its receipt via the service-only RPC. Installation does not file a ticket or send email. It is a database prerequisite, not evidence that the corresponding API revision is serving all hosts.
- Agent creation and profile editing support a supervisor. The existing supervisor index and self-FK were confirmed. Three private-function-backed triggers now check hierarchy changes; no historical graph scan or repair was performed.
- The routed WhatsApp text store calls the bounded Zavu receipt lookup. The function reads only the matching signed inbound receipt under its server-only privilege; installation does not replay or process any webhook. The scanned webhook table heap was about 1.2 MiB at preflight.
- The two colliding local files were renumbered **without changing their SQL** in the owning source repositories and mirrored into the canonical schema. The existing remote entries `20261120233000_assistant_lead_bulk_operations` and `20261126220000_emergency_workspace_license` were not edited or replayed. Other environments must check their own history and catalog before using the renumbered files.

## Verification

Every file was compared with its owning repository and pinned hash, rehearsed with rollback, then installed in its own transaction with bounded statement/lock waits, matching history and a schema-cache notification. Connections used the canonical project-matched session pooler with certificate and hostname verification. Fresh connections checked each function body and grant/trigger contract. At **00:14:51 UTC**, an independent project check found 303 history entries (299 before), all four expected hashes, three hierarchy guards, the invoice trigger, the valid Zavu index, support-table RLS and service-only execution for both API RPCs. Both RPCs were visible through PostgREST and denied a public-key probe (`401`, `42501` rather than a missing function). The critical security check completed with no findings.

Local regression evidence: 108 web tests (currency edits, invoices, hierarchy integrity/concurrency and options), 59 Workflows renewal tests, 34 signed ingress/binding tests, ten assistant support unit tests and one disposable support SQL test. No production test user, invoice, ticket, email, message, deployment, worker restart or feature-flag change was used to validate this rollout.

## Deliberately not installed

- **Records locking and bulk trash:** current bulk trash requires `records_lock_private.fence(uuid,boolean,boolean)`. It is absent and the proposed prerequisite failed bulk restore and embedding concurrency review. Fix and rehearse the lock protocol before either migration; do not relax the bulk RPC preflight.
- **HR assistant bridge:** the API has an opt-in consumer, but shared Makinari lacks `pg_cron` and its migration role cannot set `request.jwt.claim.sub`, which the SQL requires. Enabling the extension alone would not resolve this. No scheduler, session impersonation workaround or new permission was installed. Review a hosted-compatible actor boundary and draft cleanup in staging first.
- **Connector catalog default:** current permission code explicitly handles opted-out reads; the historical finalizer would replace newer `direct` host behavior. A policy change requires a separate forward migration, not replay.
- **Connector RPC retirement:** absence of direct references in the checked-out application code does not establish that all deployed consumers have been upgraded. Keep the legacy RPC until verified.
- **Existing effects and historical exceptions:** no replay of the pending-work table, POS cancel RPC, late-payment license objects, or valid outreach index. Unmatched ledger versions alone are not authorization to rerun backfills, snapshots or grants.