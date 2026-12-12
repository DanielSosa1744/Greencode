-- Migration: Composable botanical names (base name + epithet), micro-stories, and varied prefixes
-- Scope: Per-nursery uniqueness via existing nursery_name_usage + epithet pairing

-- 1. Create plant_epithets table
create table if not exists public.plant_epithets (
  id uuid primary key default gen_random_uuid(),
  label_m text not null,
  label_f text not null,
  categories text[],
  trait_tag text,
  story_tone text not null check (story_tone in ('first', 'third')),
  story_template text not null,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

alter table public.plant_epithets enable row level security;

drop policy if exists "Public can read active plant epithets" on public.plant_epithets;
create policy "Public can read active plant epithets"
  on public.plant_epithets
  for select
  to anon, authenticated
  using (active = true);

-- 2. Extend plant_instances to store materialized name, prefix, and story
alter table public.plant_instances
  add column if not exists epithet_id uuid references public.plant_epithets(id) on delete set null,
  add column if not exists name_prefix text,
  add column if not exists display_name text,
  add column if not exists name_story text;

create index if not exists idx_plant_instances_nursery_name_epithet
  on public.plant_instances (nursery_id, assigned_name_id, epithet_id)
  where status = 'activated' and epithet_id is not null;

-- 3. Update reveal_plant_instance_name RPC
create or replace function public.reveal_plant_instance_name(p_qr_token text)
returns jsonb
language plpgsql
security definer
set search_path to 'public'
as $function$
declare
  v_instance record;
  v_plant record;
  v_name_id uuid;
  v_name text;
  v_gender text;
  v_cycle int;
  v_epithet record;
  v_epithet_label text;
  v_full_name text;
  v_story text;
  v_prefix text;
  v_first_prefixes text[] := array['Me llamo', 'Podés decirme', 'En casa soy', 'Me conocen como'];
  v_third_prefixes_m text[] := array['Apodo de vivero:', 'Alias botánico:', 'Nombre de fantasía:', 'Bautizado como'];
  v_third_prefixes_f text[] := array['Apodo de vivero:', 'Alias botánico:', 'Nombre de fantasía:', 'Bautizada como'];
  v_third_prefixes_n text[] := array['Apodo de vivero:', 'Alias botánico:', 'Nombre de fantasía:', 'Identidad:'];
begin
  select
    pi.id,
    pi.nursery_id,
    pi.plant_id,
    pi.assigned_name_id,
    pi.epithet_id,
    pi.name_prefix,
    pi.display_name,
    pi.name_story,
    pi.status,
    n.proper_names_enabled
  into v_instance
  from public.plant_instances pi
  join public.nurseries n on n.id = pi.nursery_id
  where pi.qr_token = p_qr_token
  for update of pi;

  if not found or v_instance.status = 'void' then
    return jsonb_build_object('found', false, 'enabled', false, 'assigned_name', null);
  end if;

  if not v_instance.proper_names_enabled then
    return jsonb_build_object('found', true, 'enabled', false, 'assigned_name', null);
  end if;

  if v_instance.status = 'activated' and v_instance.assigned_name_id is not null then
    select name into v_name from public.plant_names where id = v_instance.assigned_name_id;
    return jsonb_build_object(
      'found', true,
      'enabled', true,
      'assigned_name', coalesce(v_instance.display_name, v_name),
      'name_prefix', coalesce(v_instance.name_prefix, 'Me llamo'),
      'name_story', v_instance.name_story,
      'is_first_scan', false,
      'status', 'activated'
    );
  end if;

  select category, light, water, pets, difficulty
  into v_plant
  from public.plants
  where id = v_instance.plant_id;

  select coalesce(max(cycle_number), 1)
  into v_cycle
  from public.nursery_name_usage
  where nursery_id = v_instance.nursery_id;

  select pn.id, pn.name, pn.gender_category
  into v_name_id, v_name, v_gender
  from public.plant_names pn
  where pn.active = true
    and not exists (
      select 1
      from public.nursery_name_usage u
      where u.nursery_id = v_instance.nursery_id
        and u.cycle_number = v_cycle
        and u.name_id = pn.id
    )
  order by random()
  limit 1;

  if v_name_id is null then
    v_cycle := v_cycle + 1;
    select pn.id, pn.name, pn.gender_category
    into v_name_id, v_name, v_gender
    from public.plant_names pn
    where pn.active = true
    order by random()
    limit 1;
  end if;

  if v_name_id is null then
    return jsonb_build_object('found', true, 'enabled', true, 'assigned_name', null, 'error', 'no_names_available');
  end if;

  select pe.*
  into v_epithet
  from public.plant_epithets pe
  where pe.active = true
    and (pe.categories is null or v_plant.category = any(pe.categories))
    and (
      pe.trait_tag is null
      or (pe.trait_tag = 'pets_safe' and v_plant.pets ilike '%segura%')
      or (pe.trait_tag = 'low_light' and (v_plant.light ilike '%indirecta%' or v_plant.light ilike '%sombra%'))
      or (pe.trait_tag = 'full_sun' and v_plant.light ilike '%sol%')
      or (pe.trait_tag = 'easy' and v_plant.difficulty = 'Fácil')
      or (pe.trait_tag = 'drought_tolerant' and (v_plant.water ilike '%escas%' or v_plant.water ilike '%poco%' or v_plant.category in ('Cactus', 'Suculentas')))
    )
    and not exists (
      select 1
      from public.plant_instances pi2
      where pi2.nursery_id = v_instance.nursery_id
        and pi2.assigned_name_id = v_name_id
        and pi2.epithet_id = pe.id
        and pi2.status = 'activated'
    )
  order by
    (case when pe.categories is not null or pe.trait_tag is not null then 0 else 1 end),
    random()
  limit 1;

  if not found then
    select pe.*
    into v_epithet
    from public.plant_epithets pe
    where pe.active = true
      and (pe.categories is null or v_plant.category = any(pe.categories))
      and (
        pe.trait_tag is null
        or (pe.trait_tag = 'pets_safe' and v_plant.pets ilike '%segura%')
        or (pe.trait_tag = 'low_light' and (v_plant.light ilike '%indirecta%' or v_plant.light ilike '%sombra%'))
        or (pe.trait_tag = 'full_sun' and v_plant.light ilike '%sol%')
        or (pe.trait_tag = 'easy' and v_plant.difficulty = 'Fácil')
        or (pe.trait_tag = 'drought_tolerant' and (v_plant.water ilike '%escas%' or v_plant.water ilike '%poco%' or v_plant.category in ('Cactus', 'Suculentas')))
      )
    order by random()
    limit 1;
  end if;

  if not found then
    select pe.*
    into v_epithet
    from public.plant_epithets pe
    where pe.active = true
    order by random()
    limit 1;
  end if;

  if v_epithet.id is not null then
    v_epithet_label := case when v_gender = 'feminine' then v_epithet.label_f else v_epithet.label_m end;
    v_full_name := v_name || ' ' || v_epithet_label;
    v_story := replace(replace(v_epithet.story_template, '{full}', v_full_name), '{base}', v_name);

    if v_epithet.story_tone = 'first' then
      v_prefix := v_first_prefixes[1 + floor(random() * array_length(v_first_prefixes, 1))::int];
    elsif v_gender = 'feminine' then
      v_prefix := v_third_prefixes_f[1 + floor(random() * array_length(v_third_prefixes_f, 1))::int];
    elsif v_gender = 'masculine' then
      v_prefix := v_third_prefixes_m[1 + floor(random() * array_length(v_third_prefixes_m, 1))::int];
    else
      v_prefix := v_third_prefixes_n[1 + floor(random() * array_length(v_third_prefixes_n, 1))::int];
    end if;
  else
    v_full_name := v_name;
    v_prefix := 'Me llamo';
    v_story := null;
  end if;

  insert into public.nursery_name_usage (nursery_id, name_id, cycle_number, plant_instance_id)
  values (v_instance.nursery_id, v_name_id, v_cycle, v_instance.id);

  update public.plant_instances
  set assigned_name_id = v_name_id,
      epithet_id = v_epithet.id,
      name_prefix = v_prefix,
      display_name = v_full_name,
      name_story = v_story,
      status = 'activated',
      activated_at = now()
  where id = v_instance.id;

  return jsonb_build_object(
    'found', true,
    'enabled', true,
    'assigned_name', v_full_name,
    'name_prefix', v_prefix,
    'name_story', v_story,
    'is_first_scan', true,
    'status', 'activated'
  );
end;
$function$;

-- 4. Seed 40 additional base names (idempotent) to expand base pool to 100+
insert into public.plant_names (name, gender_category, active)
select v.name, v.gender_category, true
from (values
  ('Alba', 'feminine'),
  ('Vega', 'feminine'),
  ('Siena', 'feminine'),
  ('Gala', 'feminine'),
  ('Brisa', 'feminine'),
  ('Nora', 'feminine'),
  ('Clara', 'feminine'),
  ('Cora', 'feminine'),
  ('Iris', 'feminine'),
  ('Vera', 'feminine'),
  ('Flora', 'feminine'),
  ('Luna', 'feminine'),
  ('Alma', 'feminine'),
  ('Mora', 'feminine'),
  ('Maya', 'feminine'),
  ('Ciro', 'masculine'),
  ('Milo', 'masculine'),
  ('Otto', 'masculine'),
  ('Bosco', 'masculine'),
  ('Atlas', 'masculine'),
  ('Teo', 'masculine'),
  ('Tadeo', 'masculine'),
  ('Camilo', 'masculine'),
  ('Bastian', 'masculine'),
  ('Rocco', 'masculine'),
  ('Salvador', 'masculine'),
  ('Lorenzo', 'masculine'),
  ('Amadeo', 'masculine'),
  ('Iñaki', 'masculine'),
  ('Vito', 'masculine'),
  ('Nube', 'neutral'),
  ('Rocío', 'neutral'),
  ('Sora', 'neutral'),
  ('Pampa', 'neutral'),
  ('Iguazú', 'neutral'),
  ('Bossa', 'neutral'),
  ('Jazz', 'neutral'),
  ('Zen', 'neutral'),
  ('Sol', 'neutral'),
  ('Faro', 'neutral')
) as v(name, gender_category)
where not exists (
  select 1 from public.plant_names pn where lower(pn.name) = lower(v.name)
);

-- 5. Seed 50+ curated epithets with varied tones (1st & 3rd person) and plant-aware traits
insert into public.plant_epithets (label_m, label_f, categories, trait_tag, story_tone, story_template, active)
select v.label_m, v.label_f, v.categories, v.trait_tag, v.story_tone, v.story_template, true
from (values
  -- Luz indirecta / Interior
  ('del Bosque', 'del Bosque', array['Interior'], 'low_light', 'third', 'En el vivero se ganó ese apodo porque siempre terminaba en el rincón más tranquilo, lejos del sol directo. Con luz filtrada se siente como en casa.'),
  ('de Sombra', 'de Sombra', array['Interior'], 'low_light', 'first', 'Hago honor al apodo: prefiero los rincones serenos con luz suave antes que la ventana donde pega el sol fuerte.'),
  ('de Bruma', 'de Bruma', array['Interior'], 'low_light', 'third', 'Bautizada por esas mañanas tranquilas con aire fresco. Agradece claridad indirecta y un ambiente que no sea demasiado seco.'),
  ('Nube Baja', 'Nube Baja', array['Interior'], 'low_light', 'third', 'Tiene la calma de un día nublado: crece sin apuro en espacios luminosos donde el sol nunca pega de lleno.'),
  ('de la Mañana', 'de la Mañana', array['Interior', 'Exterior'], 'low_light', 'first', 'Disfruto la luz amable de las primeras horas del día y prefiero descansar cuando el sol aprieta a la siesta.'),
  ('Luz Suave', 'Luz Suave', array['Interior'], 'low_light', 'third', 'En el vivero notaron que se luce mejor bajo luz tamizada, como si tuviera cortina de lino todo el año.'),
  ('del Living', 'del Living', array['Interior'], null, 'first', 'Nací para acompañar interiores: dame un lugar claro cerca de una ventana y me adapto rápido al ritmo de tu casa.'),
  ('del Rincón', 'del Rincón', array['Interior'], 'low_light', 'third', 'Dicen que {base} siempre elige la esquina más acogedora del ambiente. No pide sol directo para verse increíble.'),

  -- Sol pleno / Exterior
  ('del Sol', 'del Sol', array['Exterior', 'Aromáticas', 'Suculentas', 'Cactus'], 'full_sun', 'third', 'Tiene espíritu de verano: cuanto más sol directo recibe en el día, más firme y pareja crece.'),
  ('del Sur', 'del Sur', array['Exterior', 'Suculentas', 'Cactus'], 'full_sun', 'first', 'Vengo con energía de aire libre y cielo abierto. Dame buena luz y tierra que drene rápido, que del resto me encargo yo.'),
  ('Solsticio', 'Solsticio', array['Exterior', 'Suculentas', 'Cactus'], 'full_sun', 'third', 'Se ganó el apodo en pleno enero: el sol de verdad no la asusta, al contrario, es cuando mejor se pone.'),
  ('de Mediodía', 'de Mediodía', array['Exterior', 'Cactus'], 'full_sun', 'first', 'No le esquivo al sol fuerte: un balcón luminoso o un patio abierto son mi lugar favorito en el mundo.'),
  ('Horizonte', 'Horizonte', array['Exterior'], 'full_sun', 'third', 'Le dicen {full} porque pide cielo abierto, aire corriendo y luz generosa para desplegar todo su porte.'),
  ('Viento Norte', 'Viento Norte', array['Exterior'], null, 'first', 'Me gusta sentir el aire libre y los cambios de estación. Soy de exterior y agradezco espacio para respirar.'),

  -- Resistentes / Fácil cuidado / Sequía
  ('Raíz Firme', 'Raíz Firme', null, 'easy', 'third', 'Dicen que {base} no se inmuta por nada: aguanta algún olvido de riego y sigue adelante sin perder la compostura.'),
  ('Todoterreno', 'Todoterreno', null, 'easy', 'first', 'Soy de bajo mantenimiento y cero dramas. Si recién arrancás con las plantas, nos vamos a llevar bárbaro.'),
  ('Sereno', 'Serena', null, 'easy', 'third', 'En el vivero era la más tranquila del lote: pide lo justo, avisa con tiempo y no exige atención todos los días.'),
  ('Sin Apuro', 'Sin Apuro', array['Suculentas', 'Cactus', 'Interior'], 'drought_tolerant', 'first', 'Mi regla de oro es simple: prefiero quedarme corta de agua antes que tener las raíces encharcadas.'),
  ('del Desierto', 'del Desierto', array['Suculentas', 'Cactus'], 'drought_tolerant', 'third', 'Guarda reservas como si viviera entre médanos: riegos espaciados y sustrato bien suelto son todo su secreto.'),
  ('de Piedra', 'de Piedra', array['Cactus', 'Suculentas'], 'drought_tolerant', 'first', 'Aguanto semanas con poca agua y mucha luz. Solo te pido que la maceta drene rápido cuando me regás.'),
  ('Calma Chicha', 'Calma Chicha', null, 'easy', 'third', 'No hace escándalo por un día sin riego ni por una mudanza de maceta: es pura paciencia vegetal.'),
  ('Paso Firme', 'Paso Firme', null, 'easy', 'first', 'Crezco a mi ritmo y perdono errores de principiante. Con luz acorde y drenaje limpio, voy sobre rieles.'),

  -- Pet friendly
  ('Buen Vecino', 'Buena Vecina', null, 'pets_safe', 'first', 'Hago honor al apodo: soy segura para convivir con perros y gatos curiosos sin riesgos en casa.'),
  ('de Confianza', 'de Confianza', null, 'pets_safe', 'third', 'Apta para hogares con mascotas exploradoras: puede estar al alcance de hocicos curiosos sin sustos.'),
  ('Cero Drama', 'Cero Drama', null, 'pets_safe', 'first', 'Tranquila, amigable y apta para convivir con mascotas. Lo único que te pido es que no me usen la maceta de cama.'),
  ('Amigable', 'Amigable', null, 'pets_safe', 'third', 'Se ganó el mote porque se lleva bien con toda la casa, incluidos perros y gatos que pasan a saludar.'),

  -- Aromáticas
  ('de Cocina', 'de Cocina', array['Aromáticas'], null, 'first', 'Soy pura frescura: con buena luz y riegos parejos sin encharcar, perfumo todo el espacio donde me pongas.'),
  ('Aroma Fresco', 'Aroma Fresco', array['Aromáticas'], null, 'third', 'Basta rozarle una hoja al pasar para entender por qué le pusieron {full}: pura energía aromática.'),
  ('de Huerta', 'de Huerta', array['Aromáticas'], null, 'first', 'Me encanta que me poden las puntas de vez en cuando: cuanto más me usás con cariño, más brotes nuevos saco.'),
  ('Brote Vivo', 'Brote Vivo', array['Aromáticas', 'Exterior'], null, 'third', 'Crece con chispa y llena el aire de perfume apenas recibe unas horas de sol amable.'),

  -- Generales / Poéticos / Bitácora (aplican a cualquier especie)
  ('Silvestre', 'Silvestre', null, null, 'third', 'Conserva algo de aire libre y espontáneo, como si hubiera crecido sola en el borde de un sendero.'),
  ('de Tierra', 'de Tierra', null, null, 'first', 'Mi secreto no está en las hojas sino abajo: un sustrato aireado y suelto me mantiene sana todo el año.'),
  ('del Alba', 'del Alba', null, null, 'third', 'Le pusieron así porque las mañanas le sientan increíble; es el mejor momento para revisar si necesita agua.'),
  ('de Otoño', 'de Otoño', null, null, 'first', 'Me adapto al paso de las estaciones: en verano pido un poco más de agua y en invierno bajo un cambio.'),
  ('Hoja Viva', 'Hoja Viva', null, null, 'third', 'Cada hoja nueva que abre cuenta cómo viene el ambiente: si la ves firme y brillante, estás haciendo todo bien.'),
  ('del Patio', 'del Patio', null, null, 'first', 'Me gusta sentirme parte de la rutina de la casa: un vistazo rápido cada tanto vale más que mil cuidados de golpe.'),
  ('de Lluvia', 'de Lluvia', null, null, 'third', 'Agradece el agua reposada o de lluvia cuando toca regar, siempre dejando escurrir el exceso.'),
  ('Faro', 'Faro', null, null, 'first', 'Ideal para recibir a la gente apenas entra: doy vida al espacio sin pedir protagonismo exagerado.'),
  ('del Río', 'del Río', null, null, 'third', 'En el vivero le decían {full} por esa frescura constante que aporta apenas entra a un ambiente.'),
  ('Brújula', 'Brújula', null, null, 'first', 'Si ves que me inclino despacito hacia la ventana, es mi forma de decirte hacia dónde estoy buscando la luz.'),
  ('de Estudio', 'de Estudio', null, null, 'third', 'Compañera silenciosa de escritorio o mesa de trabajo: aporta verde y calma sin distraer.'),
  ('Estación Sur', 'Estación Sur', null, null, 'first', 'Vengo lista para acompañarte todo el año, ajustando mis riegos según haga calor o frío.'),
  ('de Taller', 'de Taller', null, null, 'third', 'Tiene pinta de planta con historia: queda igual de bien en una maceta de barro gastada que en cerámica moderna.'),
  ('Aire Puro', 'Aire Puro', null, null, 'first', 'Limpiarme las hojas del polvo con un paño húmedo cada tanto me ayuda a respirar y lucirme mucho más.'),
  ('de Domingo', 'de Domingo', null, null, 'third', 'Tiene ritmo de domingo tranquilo: sin apuros, con buena luz y un riego pensado en lugar de automático.'),
  ('Semilla', 'Semilla', null, null, 'first', 'Cada brote nuevo es una pequeña victoria; dame tiempo para acomodarme a tu casa y te lo devuelvo en hojas.'),
  ('del Jardín', 'del Jardín', null, null, 'third', 'Lleva el nombre de los clásicos del vivero: noble, vistosa y agradecida cuando se respetan sus tiempos.'),
  ('Verde Sur', 'Verde Sur', null, null, 'first', 'Soy un pedacito de naturaleza en maceta: observame la tierra antes de regar y nos vamos a entender perfecto.'),
  ('de Niebla', 'de Niebla', null, null, 'third', 'Su apodo recuerda a las mañanas frescas; prefiere ambientes ventilados sin corrientes de aire helado.'),
  ('Compa', 'Compa', null, null, 'first', 'Más que adorno, vengo a hacerte compañía: con luz acorde y cariño constante, crecemos juntos.')
) as v(label_m, label_f, categories, trait_tag, story_tone, story_template)
where not exists (
  select 1 from public.plant_epithets pe where pe.label_m = v.label_m and pe.label_f = v.label_f
);
