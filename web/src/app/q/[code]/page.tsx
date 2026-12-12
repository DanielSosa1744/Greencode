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
    return {
      title: 'Ficha no encontrada — GreenCode',
      openGraph: {
        type: 'website',
        url: `/q/${code}`,
        siteName: 'GreenCode',
        title: 'Ficha no encontrada — GreenCode',
        description: 'Fichas digitales con códigos QR para viveros y tiendas de plantas.',
        images: [
          {
            url: '/icons/icon-512.png',
            type: 'image/png',
            width: 512,
            height: 512,
            alt: 'GreenCode',
          },
        ],
      },
    };
  }

  const title = `${plant.name} (${plant.scientific_name}) — GreenCode`;
  const description =
    plant.description || 'Ficha digital de cuidados en GreenCode.';
  const previewImage = plant.image_url || '/icons/icon-512.png';
  const ogImage = plant.image_url
    ? { url: plant.image_url, alt: plant.name }
    : {
        url: '/icons/icon-512.png',
        type: 'image/png',
        width: 512,
        height: 512,
        alt: plant.name,
      };

  return {
    title,
    description,
    openGraph: {
      type: 'article',
      url: `/q/${code}`,
      siteName: 'GreenCode',
      title,
      description,
      images: [ogImage],
    },
    twitter: {
      card: 'summary_large_image',
      title,
      description,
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
  let properNamePrefix: string | null = null;
  let properNameStory: string | null = null;

  if (instanceToken && instanceToken.trim()) {
    const { data: reveal } = await supabase.rpc('reveal_plant_instance_name', {
      p_qr_token: instanceToken.trim(),
    });
    if (reveal && typeof reveal === 'object' && 'assigned_name' in reveal) {
      const revealObj = reveal as {
        assigned_name?: string | null;
        name_prefix?: string | null;
        name_story?: string | null;
      };
      properName = revealObj.assigned_name || null;
      properNamePrefix = revealObj.name_prefix || null;
      properNameStory = revealObj.name_story || null;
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
        properNamePrefix={properNamePrefix}
        properNameStory={properNameStory}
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
