-- Migración: control de caducidad de planes en nurseries
-- Impacto: agrega columna nullable plan_expires_at y actualiza RPCs de manager.
-- Compatible con filas existentes (plan_expires_at = NULL).

ALTER TABLE public.nurseries
ADD COLUMN IF NOT EXISTS plan_expires_at timestamptz NULL;

CREATE OR REPLACE FUNCTION public.admin_get_overview()
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'auth'
AS $function$
declare
  v_nurseries jsonb;
  v_requests jsonb;
  v_totals jsonb;
begin
  if not public.is_greencode_admin() then
    raise exception 'Unauthorized';
  end if;

  select coalesce(jsonb_agg(row_to_json(t) order by t.created_at desc), '[]'::jsonb)
  into v_nurseries
  from (
    select
      n.id,
      n.name,
      n.slug,
      n.plan,
      n.plan_expires_at,
      n.whatsapp_phone,
      n.proper_names_enabled,
      n.created_at,
      u.email as owner_email,
      (select count(*) from public.plants p where p.nursery_id = n.id) as plant_count,
      (select count(*) from public.scan_events e where e.nursery_id = n.id and e.event_type = 'scan') as scan_count,
      (select count(*) from public.scan_events e where e.nursery_id = n.id and e.event_type = 'whatsapp_click') as whatsapp_count
    from public.nurseries n
    left join auth.users u on u.id = n.owner_id
  ) t;

  select coalesce(jsonb_agg(row_to_json(r) order by r.created_at desc), '[]'::jsonb)
  into v_requests
  from (
    select
      pr.id,
      pr.nursery_id,
      n.name as nursery_name,
      n.plan as current_plan,
      pr.requested_plan,
      pr.contact_email,
      pr.status,
      pr.created_at
    from public.plan_requests pr
    join public.nurseries n on n.id = pr.nursery_id
  ) r;

  select jsonb_build_object(
    'total_nurseries', (select count(*) from public.nurseries),
    'pro_nurseries', (select count(*) from public.nurseries where plan = 'pro'),
    'enterprise_nurseries', (select count(*) from public.nurseries where plan = 'enterprise'),
    'total_plants', (select count(*) from public.plants),
    'total_scans', (select count(*) from public.scan_events where event_type = 'scan'),
    'total_whatsapp_clicks', (select count(*) from public.scan_events where event_type = 'whatsapp_click'),
    'pending_requests', (select count(*) from public.plan_requests where status = 'pending')
  )
  into v_totals;

  return jsonb_build_object(
    'nurseries', v_nurseries,
    'plan_requests', v_requests,
    'totals', v_totals
  );
end;
$function$;

DROP FUNCTION IF EXISTS public.admin_update_nursery_plan(uuid, text, uuid, text);

CREATE OR REPLACE FUNCTION public.admin_update_nursery_plan(
  p_nursery_id uuid,
  p_plan text,
  p_request_id uuid DEFAULT NULL::uuid,
  p_request_status text DEFAULT 'approved'::text,
  p_extend_days integer DEFAULT NULL::integer,
  p_expires_at timestamp with time zone DEFAULT NULL::timestamp with time zone
)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
declare
  v_new_expires_at timestamptz;
begin
  if not public.is_greencode_admin() then
    raise exception 'Unauthorized';
  end if;

  if p_plan not in ('free', 'pro', 'enterprise') then
    raise exception 'Invalid plan';
  end if;

  if p_request_status not in ('pending', 'approved', 'rejected') then
    raise exception 'Invalid request status';
  end if;

  if p_request_status <> 'rejected' then
    if p_plan = 'free' then
      v_new_expires_at := null;
    elsif p_expires_at is not null then
      v_new_expires_at := p_expires_at;
    elsif p_extend_days is not null and p_extend_days > 0 then
      select greatest(coalesce(plan_expires_at, now()), now()) + make_interval(days => p_extend_days)
      into v_new_expires_at
      from public.nurseries
      where id = p_nursery_id;
    else
      select coalesce(plan_expires_at, now() + interval '30 days')
      into v_new_expires_at
      from public.nurseries
      where id = p_nursery_id;
    end if;

    update public.nurseries
    set plan = p_plan,
        plan_expires_at = v_new_expires_at,
        updated_at = now()
    where id = p_nursery_id;
  end if;

  if p_request_id is not null then
    update public.plan_requests
    set status = p_request_status
    where id = p_request_id;
  elsif p_request_status = 'approved' then
    update public.plan_requests
    set status = 'approved'
    where nursery_id = p_nursery_id
      and status = 'pending';
  end if;

  return jsonb_build_object('ok', true, 'plan_expires_at', v_new_expires_at);
end;
$function$;

-- Plan de reversión (ejecutar solo si se necesita revertir):
-- DROP FUNCTION IF EXISTS public.admin_update_nursery_plan(uuid, text, uuid, text, integer, timestamptz);
-- ALTER TABLE public.nurseries DROP COLUMN IF EXISTS plan_expires_at;
