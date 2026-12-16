BEGIN;

-- Canonical baseline 004/023/059: the public functions are location ACL
-- wrappers, NOT the public SQL functions in the historical Workflows migration.
-- Abort on missing/drifted definitions. Replace only the three private bodies,
-- keeping function identities, security settings, and all existing ACLs.
DO $$
BEGIN
  IF EXISTS (
    SELECT FROM (VALUES
      ('public.claim_approved_message(uuid,uuid)', '5f156774f31aad22198c3afcc6de780f'),
      ('location_acl_private.original_4228220(uuid,uuid)', 'dd86abfeeab43593e6a6c848a46ba7fa'),
      ('public.claim_approved_messages_batch(jsonb)', 'e3b221a8d73d12c3ae8c68260e3a9876'),
      ('location_acl_private.original_4228221(jsonb)', '0982f74c07f43b29f53a3f130d905670'),
      ('public.reset_stuck_sending_messages(timestamptz,integer)', '13f93dbe6eefabaa7c749e4686fc298b'),
      ('location_acl_private.original_4228222(timestamptz,integer)', '1b5d26799fae5133600947d2239956da')
    ) AS expected(signature, source_md5)
    LEFT JOIN pg_catalog.pg_proc p ON p.oid = to_regprocedure(expected.signature)
    WHERE md5(p.prosrc) IS DISTINCT FROM expected.source_md5
  ) THEN
    RAISE EXCEPTION 'Approval RPCs differ from audited baseline; review before rollout';
  END IF;
END;
$$;

CREATE OR REPLACE FUNCTION location_acl_private.original_4228220(p_message_id uuid, p_conversation_id uuid) RETURNS boolean
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  WITH claimed AS (
    UPDATE public.messages
    SET
      custom_data = jsonb_set(
        coalesce(custom_data, '{}'::jsonb),
        '{status}',
        to_jsonb('sending'::text),
        true
      ),
      updated_at = now()
    WHERE id = p_message_id
      AND conversation_id = p_conversation_id
      AND custom_data->>'status' = 'accepted'
      AND custom_data->>'dispatch_owner' IS DISTINCT FROM 'chat_intervention'
    RETURNING id
  )
  SELECT EXISTS (SELECT 1 FROM claimed);
$$;

CREATE OR REPLACE FUNCTION location_acl_private.original_4228221(p_messages jsonb) RETURNS TABLE(message_id uuid)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  WITH requested AS (
    SELECT DISTINCT item.message_id, item.conversation_id
    FROM jsonb_to_recordset(coalesce(p_messages, '[]'::jsonb))
      AS item(message_id uuid, conversation_id uuid)
  ),
  claimed AS (
    UPDATE public.messages AS messages
    SET
      custom_data = jsonb_set(
        coalesce(messages.custom_data, '{}'::jsonb),
        '{status}',
        to_jsonb('sending'::text),
        true
      ),
      updated_at = now()
    FROM requested
    WHERE messages.id = requested.message_id
      AND messages.conversation_id = requested.conversation_id
      AND messages.custom_data->>'status' = 'accepted'
      AND messages.custom_data->>'dispatch_owner' IS DISTINCT FROM 'chat_intervention'
    RETURNING messages.id
  )
  SELECT claimed.id AS message_id FROM claimed;
$$;

CREATE OR REPLACE FUNCTION location_acl_private.original_4228222(p_cutoff timestamp with time zone, p_limit integer DEFAULT 500) RETURNS integer
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  WITH candidates AS (
    SELECT id
    FROM public.messages
    WHERE custom_data->>'status' = 'sending'
      AND custom_data->>'dispatch_owner' IS DISTINCT FROM 'chat_intervention'
      AND updated_at < p_cutoff
    ORDER BY updated_at
    LIMIT greatest(1, least(coalesce(p_limit, 500), 2000))
    FOR UPDATE SKIP LOCKED
  ),
  reset AS (
    UPDATE public.messages AS messages
    SET
      custom_data = jsonb_set(
        coalesce(messages.custom_data, '{}'::jsonb),
        '{status}',
        to_jsonb('accepted'::text),
        true
      ),
      updated_at = now()
    FROM candidates
    WHERE messages.id = candidates.id
      AND messages.custom_data->>'status' = 'sending'
      AND messages.custom_data->>'dispatch_owner' IS DISTINCT FROM 'chat_intervention'
    RETURNING messages.id
  )
  SELECT count(*)::integer FROM reset;
$$;

COMMIT;
