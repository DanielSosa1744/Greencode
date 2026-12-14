-- Migration: Allow GreenCode admins to update cover & gallery photos in master_species

create or replace function public.admin_update_master_species_photos(
  p_scientific_name text,
  p_default_image_url text,
  p_gallery_urls text[]
)
returns jsonb
language plpgsql
security definer
set search_path to 'public'
as $function$
declare
  v_updated_count integer := 0;
begin
  if not public.is_greencode_admin() then
    raise exception 'Unauthorized';
  end if;

  if trim(coalesce(p_scientific_name, '')) = '' then
    raise exception 'scientific_name is required';
  end if;

  update public.master_species
  set
    default_image_url = nullif(trim(coalesce(p_default_image_url, '')), ''),
    gallery_urls = coalesce(p_gallery_urls, '{}'::text[])
  where lower(trim(scientific_name)) = lower(trim(p_scientific_name));

  get diagnostics v_updated_count = row_count;

  return jsonb_build_object(
    'updated_count', v_updated_count
  );
end;
$function$;
