BEGIN;

-- Keep the tenant/lead predicate on conversations, not in a correlated
-- PostgREST embed evaluated for every row of the global messages PK.
CREATE FUNCTION public.outreach_history_page(p_site_id uuid, p_lead_id uuid, p_after_id uuid)
RETURNS TABLE(id uuid, role text, created_at timestamptz, custom_data jsonb)
LANGUAGE sql STABLE SECURITY INVOKER SET search_path = ''
AS $$
  SELECT m.id, m.role::text, m.created_at, m.custom_data
  FROM public.conversations AS c
  JOIN public.messages AS m ON m.conversation_id = c.id
  WHERE c.site_id = p_site_id AND c.lead_id = p_lead_id
    AND (p_after_id IS NULL OR m.id > p_after_id)
  ORDER BY m.id
  LIMIT 1000
$$;

REVOKE ALL ON FUNCTION public.outreach_history_page(uuid, uuid, uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.outreach_history_page(uuid, uuid, uuid) TO service_role;
NOTIFY pgrst, 'reload schema';
COMMIT;