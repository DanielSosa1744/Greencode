import { Suspense } from 'react';
import { redirect } from 'next/navigation';
import { createClient } from '@/lib/supabase/server';
import { DashboardClient } from '@/components/dashboard/DashboardClient';
import type {
  MasterSpecies,
  Nursery,
  Plant,
  PlantAnalytics,
} from '@/types/database';

function buildDefaultNurserySlug() {
  return `mi-vivero-${crypto.randomUUID().slice(0, 6)}`;
}

async function DashboardContent() {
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
  }

  if (!nursery) {
    redirect('/login');
  }

  const [{ data: plants }, { data: masterSpecies }, { data: analytics }] =
    await Promise.all([
      supabase
        .from('plants')
        .select('*')
        .eq('nursery_id', nursery.id)
        .order('created_at', { ascending: false }),
      supabase.from('master_species').select('*').order('name'),
      supabase
        .from('plant_analytics')
        .select('*')
        .eq('nursery_id', nursery.id),
    ]);

  return (
    <DashboardClient
      nursery={nursery as Nursery}
      initialPlants={(plants || []) as Plant[]}
      masterSpecies={(masterSpecies || []) as MasterSpecies[]}
      analytics={(analytics || []) as PlantAnalytics[]}
    />
  );
}

export default function DashboardPage() {
  return (
    <Suspense fallback={<div className="min-h-screen bg-[#F5F5F5] p-8 text-sm text-neutral-500">Cargando panel...</div>}>
      <DashboardContent />
    </Suspense>
  );
}
