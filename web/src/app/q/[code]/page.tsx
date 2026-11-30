import { Suspense } from 'react';
import { notFound } from 'next/navigation';
import type { Metadata } from 'next';
import { createClient } from '@/lib/supabase/server';
import { PublicPlantSheet } from '@/components/plants/PublicPlantSheet';
import type { Nursery, Plant } from '@/types/database';

interface PageProps {
  params: Promise<{ code: string }>;
}

export async function generateMetadata({ params }: PageProps): Promise<Metadata> {
  const { code } = await params;
  const supabase = await createClient();

  const { data: plant } = await supabase
    .from('plants')
    .select('name, scientific_name, description')
    .eq('short_code', code)
    .eq('qr_active', true)
    .single();

  if (!plant) {
    return { title: 'Ficha no encontrada — GreenCode' };
  }

  return {
    title: `${plant.name} (${plant.scientific_name}) — GreenCode`,
    description: plant.description,
  };
}

async function PublicQrContent({ params }: PageProps) {
  const { code } = await params;
  const supabase = await createClient();

  const { data: plant } = await supabase
    .from('plants')
    .select('*, nurseries(id, name, whatsapp_phone, brand_color, logo_url)')
    .eq('short_code', code)
    .eq('qr_active', true)
    .single();

  if (!plant || !plant.nurseries) {
    notFound();
  }

  const nursery = plant.nurseries as unknown as Pick<
    Nursery,
    'id' | 'name' | 'whatsapp_phone' | 'brand_color' | 'logo_url'
  >;

  return (
    <main className="min-h-screen bg-[#F5F5F5] px-4 py-8 sm:py-12">
      <PublicPlantSheet plant={plant as Plant} nursery={nursery} />
      <footer className="mt-6 text-center text-xs text-neutral-500">
        Ficha digital generada con <strong>GreenCode</strong> · {nursery.name}
      </footer>
    </main>
  );
}

export default function PublicQrPage(props: PageProps) {
  return (
    <Suspense fallback={<main className="min-h-screen bg-[#F5F5F5] p-8 text-center text-sm text-neutral-500">Cargando ficha...</main>}>
      <PublicQrContent params={props.params} />
    </Suspense>
  );
}
