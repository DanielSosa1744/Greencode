-- Migration: Print requests through GreenCode Manager + 30x40mm layout support

create table if not exists public.print_requests (
  id uuid primary key default gen_random_uuid(),
  nursery_id uuid not null references public.nurseries(id) on delete cascade,
  requested_by uuid not null references auth.users(id) on delete cascade,
  layout text not null check (layout in ('3x4', '4x6', '30x40', 'thermal_60x40')),
  mode text not null check (mode in ('once', 'fill_page', 'copies')),
  copies_per_plant integer not null default 1 check (copies_per_plant between 1 and 120),
  plant_ids uuid[] not null,
  total_labels integer not null default 1 check (total_labels >= 1),
  note text,
  status text not null default 'pending' check (status in ('pending', 'printed', 'rejected')),
  created_at timestamptz not null default now(),
  processed_at timestamptz
);

create index if not exists idx_print_requests_nursery_date
  on public.print_requests(nursery_id, created_at desc);

create index if not exists idx_print_requests_status_date
  on public.print_requests(status, created_at desc);

alter table public.print_requests enable row level security;

drop policy if exists "print_requests_owner_read" on public.print_requests;
create policy "print_requests_owner_read" on public.print_requests
  for select using (
    exists (
      select 1 from public.nurseries n
      where n.id = print_requests.nursery_id and n.owner_id = auth.uid()
    )
  );

drop policy if exists "print_requests_owner_insert" on public.print_requests;
create policy "print_requests_owner_insert" on public.print_requests
  for insert with check (
    requested_by = auth.uid()
    and exists (
      select 1 from public.nurseries n
      where n.id = print_requests.nursery_id and n.owner_id = auth.uid()
    )
  );

-- Update admin_get_overview to also return print_requests and pending_print_requests
create or replace function public.admin_get_overview()
returns jsonb
language plpgsql
security definer
set search_path to 'public', 'auth'
as $function$
declare
  v_nurseries jsonb;
  v_requests jsonb;
  v_print_requests jsonb;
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

  select coalesce(jsonb_agg(row_to_json(pq) order by pq.created_at desc), '[]'::jsonb)
  into v_print_requests
  from (
    select
      p.id,
      p.nursery_id,
      n.name as nursery_name,
      n.proper_names_enabled,
      p.layout,
      p.mode,
      p.copies_per_plant,
      cardinality(p.plant_ids) as plant_count,
      p.total_labels,
      p.note,
      p.status,
      p.created_at,
      p.processed_at
    from public.print_requests p
    join public.nurseries n on n.id = p.nursery_id
  ) pq;

  select jsonb_build_object(
    'total_nurseries', (select count(*) from public.nurseries),
    'pro_nurseries', (select count(*) from public.nurseries where plan = 'pro'),
    'enterprise_nurseries', (select count(*) from public.nurseries where plan = 'enterprise'),
    'total_plants', (select count(*) from public.plants),
    'total_scans', (select count(*) from public.scan_events where event_type = 'scan'),
    'total_whatsapp_clicks', (select count(*) from public.scan_events where event_type = 'whatsapp_click'),
    'pending_requests', (select count(*) from public.plan_requests where status = 'pending'),
    'pending_print_requests', (select count(*) from public.print_requests where status = 'pending')
  )
  into v_totals;

  return jsonb_build_object(
    'nurseries', v_nurseries,
    'plan_requests', v_requests,
    'print_requests', v_print_requests,
    'totals', v_totals
  );
end;
$function$;

-- RPC: Prepare labels and plant_instances for a print request in the target nursery
create or replace function public.admin_prepare_print_request(p_request_id uuid)
returns jsonb
language plpgsql
security definer
set search_path to 'public'
as $function$
declare
  v_req record;
  v_nursery record;
  v_plants jsonb;
  v_plant_list record[];
  v_per_page int;
  v_total_slots int;
  v_idx int;
  v_copy int;
  v_labels jsonb := '[]'::jsonb;
  v_token text;
  v_plant_row record;
begin
  if not public.is_greencode_admin() then
    raise exception 'Unauthorized';
  end if;

  select * into v_req
  from public.print_requests
  where id = p_request_id
  for update;

  if not found then
    raise exception 'Print request not found';
  end if;

  select id, name, proper_names_enabled
  into v_nursery
  from public.nurseries
  where id = v_req.nursery_id;

  if not found then
    raise exception 'Nursery not found';
  end if;

  select array_agg(row(p.id, p.short_code, p.name, p.scientific_name) order by p.name)
  into v_plant_list
  from public.plants p
  where p.nursery_id = v_req.nursery_id
    and p.id = any(v_req.plant_ids);

  if v_plant_list is null or array_length(v_plant_list, 1) is null then
    raise exception 'No plants found for this nursery';
  end if;

  v_per_page := case v_req.layout
    when '30x40' then 36
    when '4x6' then 24
    when 'thermal_60x40' then 1
    else 12
  end;

  if v_req.mode = 'fill_page' then
    v_total_slots := ceil(array_length(v_plant_list, 1)::numeric / v_per_page) * v_per_page;
    for v_idx in 0..(v_total_slots - 1) loop
      select id, short_code, name, scientific_name
      into v_plant_row
      from public.plants p
      where p.nursery_id = v_req.nursery_id
        and p.id = any(v_req.plant_ids)
      order by p.name
      offset (v_idx % array_length(v_plant_list, 1)) limit 1;

      v_token := null;
      if v_nursery.proper_names_enabled then
        v_token := substr(replace(gen_random_uuid()::text, '-', ''), 1, 8);
        insert into public.plant_instances (nursery_id, plant_id, qr_token, status)
        values (v_nursery.id, v_plant_row.id, v_token, 'pending');
      end if;

      v_labels := v_labels || jsonb_build_object(
        'id', v_plant_row.id,
        'short_code', v_plant_row.short_code,
        'name', v_plant_row.name,
        'scientific_name', v_plant_row.scientific_name,
        'qr_token', v_token
      );
    end loop;
  elsif v_req.mode = 'copies' then
    for v_plant_row in
      select id, short_code, name, scientific_name
      from public.plants p
      where p.nursery_id = v_req.nursery_id
        and p.id = any(v_req.plant_ids)
      order by p.name
    loop
      for v_copy in 1..v_req.copies_per_plant loop
        v_token := null;
        if v_nursery.proper_names_enabled then
          v_token := substr(replace(gen_random_uuid()::text, '-', ''), 1, 8);
          insert into public.plant_instances (nursery_id, plant_id, qr_token, status)
          values (v_nursery.id, v_plant_row.id, v_token, 'pending');
        end if;

        v_labels := v_labels || jsonb_build_object(
          'id', v_plant_row.id,
          'short_code', v_plant_row.short_code,
          'name', v_plant_row.name,
          'scientific_name', v_plant_row.scientific_name,
          'qr_token', v_token
        );
      end loop;
    end loop;
  else
    for v_plant_row in
      select id, short_code, name, scientific_name
      from public.plants p
      where p.nursery_id = v_req.nursery_id
        and p.id = any(v_req.plant_ids)
      order by p.name
    loop
      v_token := null;
      if v_nursery.proper_names_enabled then
        v_token := substr(replace(gen_random_uuid()::text, '-', ''), 1, 8);
        insert into public.plant_instances (nursery_id, plant_id, qr_token, status)
        values (v_nursery.id, v_plant_row.id, v_token, 'pending');
      end if;

      v_labels := v_labels || jsonb_build_object(
        'id', v_plant_row.id,
        'short_code', v_plant_row.short_code,
        'name', v_plant_row.name,
        'scientific_name', v_plant_row.scientific_name,
        'qr_token', v_token
      );
    end loop;
  end if;

  update public.print_requests
  set status = 'printed',
      processed_at = now()
  where id = p_request_id;

  return jsonb_build_object(
    'nursery_name', v_nursery.name,
    'layout', v_req.layout,
    'labels', v_labels
  );
end;
$function$;

create or replace function public.admin_reject_print_request(p_request_id uuid)
returns jsonb
language plpgsql
security definer
set search_path to 'public'
as $function$
begin
  if not public.is_greencode_admin() then
    raise exception 'Unauthorized';
  end if;

  update public.print_requests
  set status = 'rejected',
      processed_at = now()
  where id = p_request_id;

  return jsonb_build_object('ok', true);
end;
$function$;
