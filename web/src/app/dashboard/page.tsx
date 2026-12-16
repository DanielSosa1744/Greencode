import { Suspense } from 'react';
import { redirect } from 'next/navigation';
import { createClient } from '@/lib/supabase/server';
import { createShortCode, slugify } from '@/lib/short-code';
import { DashboardClient } from '@/components/dashboard/DashboardClient';
import type {
  MasterSpecies,
  Nursery,
  Plant,
  PlantInstance,
} from '@/types/database';

const STARTER_SPECIES_NAMES = [
  'Monstera Deliciosa',
  'Potus',
  'Jazmín',
  'Limonero 4 Estaciones',
  'Aloe Vera',
  'Aeonium Kiwi',
  'Lavanda',
  'Romero',
  'Cactus San Pedro',
  'Opuntia Microdasys (Orejas de Conejo)',
];

const MASTER_SPECIES_PAGE_SIZE = 1000;

async function fetchAllMasterSpecies(
  supabase: Awaited<ReturnType<typeof createClient>>
): Promise<MasterSpecies[]> {
  const all: MasterSpecies[] = [];
  for (let from = 0; ; from += MASTER_SPECIES_PAGE_SIZE) {
    const { data, error } = await supabase
      .from('master_species')
      .select('*')
      .order('name')
      .order('id')
      .range(from, from + MASTER_SPECIES_PAGE_SIZE - 1);

    if (error || !data || data.length === 0) break;
    all.push(...(data as MasterSpecies[]));
    if (data.length < MASTER_SPECIES_PAGE_SIZE) break;
  }
  return all;
}

function buildDefaultNurserySlug() {
  return `mi-vivero-${crypto.randomUUID().slice(0, 6)}`;
}

interface DashboardPageProps {
  searchParams: Promise<{ action?: string }>;
}

async function DashboardContent({
  searchParams,
}: {
  searchParams: Promise<{ action?: string }>;
}) {
  const { action } = await searchParams;
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  if (!user) {
    redirect('/login');
  }

  let { data: nursery } = await supabase
    .from('nurseries')
    .select('*')
    .eq('owner_id', user.id)
    .maybeSingle();

  if (!nursery) {
    const uniqueSlug = buildDefaultNurserySlug();
    const { data: created } = await supabase
      .from('nurseries')
      .insert({
        owner_id: user.id,
        name: 'Mi Vivero',
        slug: uniqueSlug,
      })
      .select('*')
      .single();
    nursery = created;

    if (nursery) {
      const { data: starterSpecies } = await supabase
        .from('master_species')
        .select('*')
        .in('name', STARTER_SPECIES_NAMES);

      if (starterSpecies && starterSpecies.length > 0) {
        const starterRows = starterSpecies.map((spec) => {
          const short_code = createShortCode();
          return {
            nursery_id: nursery.id,
            short_code,
            slug: `${slugify(spec.name) || 'planta'}-${short_code}`,
            name: spec.name,
            scientific_name: spec.scientific_name,
            common_names: spec.common_names || null,
            category: spec.category,
            difficulty: spec.difficulty,
            light: spec.light,
            water: spec.water,
            location: spec.location,
            substrate: spec.substrate,
            pets: spec.pets,
            description: spec.description,
            image_url: spec.default_image_url,
            gallery_urls: spec.gallery_urls || [],
            care_details: spec.care_details || {},
            qr_active: true,
          };
        });
        await supabase.from('plants').insert(starterRows);
      }
    }
  }

  if (!nursery) {
    redirect('/login');
  }

  const [{ data: plants }, masterSpecies, { data: instances }, { data: isAdmin }] =
    await Promise.all([
      supabase
        .from('plants')
        .select('*')
        .eq('nursery_id', nursery.id)
        .order('created_at', { ascending: false }),
      fetchAllMasterSpecies(supabase),
      supabase
        .from('plant_instances')
        .select('id, nursery_id, plant_id, qr_token, assigned_name_id, display_name, name_prefix, name_story, status, created_at, activated_at, plant_names(name)')
        .eq('nursery_id', nursery.id)
        .neq('status', 'void')
        .order('created_at', { ascending: false }),
      supabase.rpc('is_greencode_admin'),
    ]);

  const initialAction =
    action === 'import' || action === 'new' ? action : undefined;

  return (
    <DashboardClient
      nursery={nursery as Nursery}
      initialPlants={(plants || []) as Plant[]}
      masterSpecies={(masterSpecies || []) as MasterSpecies[]}
      initialInstances={(instances || []) as unknown as PlantInstance[]}
      initialAction={initialAction}
      isAdmin={Boolean(isAdmin)}
    />
  );
}

export default function DashboardPage(props: DashboardPageProps) {
  return (
    <Suspense fallback={<div className="min-h-screen bg-[#F5F5F5] p-8 text-sm text-neutral-500">Cargando panel...</div>}>
      <DashboardContent searchParams={props.searchParams} />
    </Suspense>
  );
}
