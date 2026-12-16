# Connector review conversations — applied to Makinari

Only `20261120060000_connector_review_conversations.sql` was applied to project
`rnjgeloamtszdjplmqxy` using canonical repository credentials over TLS. The
operator confirmed the public/channel protections were deployed and tested and
affected writes paused. The DDL and exact-source history entry committed together.
Recorded SHA-256: `41118e3f4260c8d2ba547ebf711e88147d251f49866060f88d54e41a71431fb4`.

Independent verification at 2026-11-20 05:24:13 UTC found one real internal
conversation with one linked, still-pending request. Existing approval decision
states were preserved under lock. No messages were attached to the internal
conversation. Both private mapping tables have RLS enabled, the link table is
not browser-readable, and the three ordinary conversation webhook triggers are
enabled with channel filters. No decision, provider execution or application
deployment was performed. Browser acceptance remains separate.
