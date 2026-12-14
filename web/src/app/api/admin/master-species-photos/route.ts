import { NextResponse } from 'next/server';
import { createClient } from '@/lib/supabase/server';

export async function POST(req: Request) {
  try {
    const supabase = await createClient();
    const {
      data: { user },
    } = await supabase.auth.getUser();

    if (!user) {
      return NextResponse.json({ error: 'No autorizado' }, { status: 401 });
    }

    const body = await req.json();
    const scientificName =
      typeof body?.scientificName === 'string' ? body.scientificName.trim() : '';
    const defaultImageUrl =
      typeof body?.defaultImageUrl === 'string'
        ? body.defaultImageUrl.trim() || null
        : null;
    const galleryUrls = Array.isArray(body?.galleryUrls)
      ? body.galleryUrls
          .filter((u: unknown): u is string => typeof u === 'string')
          .map((u: string) => u.trim())
          .filter(Boolean)
          .slice(0, 5)
      : [];

    if (!scientificName) {
      return NextResponse.json(
        { error: 'Nombre científico requerido' },
        { status: 400 }
      );
    }

    const { data, error } = await supabase.rpc(
      'admin_update_master_species_photos',
      {
        p_scientific_name: scientificName,
        p_default_image_url: defaultImageUrl,
        p_gallery_urls: galleryUrls,
      }
    );

    if (error) {
      const status = error.message.toLowerCase().includes('unauthorized')
        ? 403
        : 500;
      return NextResponse.json({ error: error.message }, { status });
    }

    const updatedCount =
      (data as { updated_count?: number } | null)?.updated_count ?? 0;

    return NextResponse.json({
      ok: true,
      updated_count: updatedCount,
    });
  } catch {
    return NextResponse.json(
      { error: 'Error interno al actualizar fotos de la biblioteca' },
      { status: 500 }
    );
  }
}
