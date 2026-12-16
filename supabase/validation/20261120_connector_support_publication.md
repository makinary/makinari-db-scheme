# Connector support publication — applied

Only `20261120050000_connector_support_publication.sql` was applied to Makinari
(`rnjgeloamtszdjplmqxy`) using canonical repository credentials over TLS. The DDL
and its exact-source migration history entry committed together. SHA-256:
`1e5d6b4f42d0a423e4e6107fc88e3ab0590e411a5a0b75fafaa2a5bea9f62cfa`.
The API, web and canonical copies matched. PostgREST schema reload was requested.

At 2026-11-20 03:30:18 UTC independent sessions verified recorded SQL, policy
RLS, index presence and service-only execution on both changed RPCs. All prior
policy fields were compared under lock; both policies were preserved, neither
published. The service-role SQL projection for the affected connector now reads
all six Access panel policy fields successfully, including `support_publication`.
The user-session browser request was not replayed. No account was re-linked,
no provider tools were called and no application deployment was performed.

Focused migration tests passed (5/5) on disposable PostgreSQL before application.
