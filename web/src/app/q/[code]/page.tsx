import { Suspense } from 'react';
import { notFound } from 'next/navigation';
import type { Metadata } from 'next';
import { createClient } from '@/lib/supabase/server';
import { PublicPlantSheet } from '@/components/plants/PublicPlantSheet';
import type { Nursery, Plant } from '@/types/database';

interface PageProps {
  params: Promise<{ code: string }>;
  searchParams: Promise<{ i?: string }>;
}

export async function generateMetadata({ params }: PageProps): Promise<Metadata> {
  const { code } = await params;
  const supabase = await createClient();

  const { data: plant } = await supabase
    .from('plants')
    .select('name, scientific_name, description, image_url')
    .eq('short_code', code)
    .eq('qr_active', true)
    .single();

  if (!plant) {
    return { title: 'Ficha no encontrada — GreenCode' };
  }

  const title = `${plant.name} (${plant.scientific_name}) — GreenCode`;
  const previewImage = plant.image_url || '/icons/icon-512.png';

  return {
    title,
    description: plant.description,
    openGraph: {
      type: 'article',
      siteName: 'GreenCode',
      title,
      description: plant.description,
      images: [{ url: previewImage, alt: plant.name }],
    },
    twitter: {
      card: 'summary_large_image',
      title,
      description: plant.description,
      images: [previewImage],
    },
  };
}

async function PublicQrContent({ params, searchParams }: PageProps) {
  const { code } = await params;
  const { i: instanceToken } = await searchParams;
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

  let properName: string | null = null;

  if (instanceToken && instanceToken.trim()) {
    const { data: reveal } = await supabase.rpc('reveal_plant_instance_name', {
      p_qr_token: instanceToken.trim(),
    });
    if (reveal && typeof reveal === 'object' && 'assigned_name' in reveal) {
      properName = (reveal as { assigned_name?: string | null }).assigned_name || null;
    }
  }

  const nursery = plant.nurseries as unknown as Pick<
    Nursery,
    'id' | 'name' | 'whatsapp_phone' | 'brand_color' | 'logo_url'
  >;

  return (
    <main className="min-h-screen w-full overflow-x-hidden bg-[#F5F5F5] px-3 py-6 sm:px-6 lg:px-8">
      <PublicPlantSheet
        plant={plant as Plant}
        nursery={nursery}
        properName={properName}
      />
      <footer className="mt-6 text-center text-xs text-neutral-500">
        Ficha digital generada con <strong>GreenCode</strong> · {nursery.name}
      </footer>
    </main>
  );
}

export default function PublicQrPage(props: PageProps) {
  return (
    <Suspense fallback={<main className="min-h-screen bg-[#F5F5F5] p-8 text-center text-sm text-neutral-500">Cargando ficha...</main>}>
      <PublicQrContent params={props.params} searchParams={props.searchParams} />
    </Suspense>
  );
}
