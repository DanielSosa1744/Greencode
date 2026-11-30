import { NextResponse } from 'next/server';
import { createClient } from '@/lib/supabase/server';
import {
  generateLabelsPdf,
  type LabelLayout,
  type LabelPlantInput,
} from '@/lib/pdf-labels';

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
    const plantIds: string[] = Array.isArray(body?.plantIds) ? body.plantIds : [];
    const mode: 'once' | 'fill_page' | 'copies' =
      body?.mode === 'fill_page' || body?.mode === 'copies' ? body.mode : 'once';
    const layout: LabelLayout =
      body?.layout === '4x6'
        ? '4x6'
        : body?.layout === 'thermal_60x40'
        ? 'thermal_60x40'
        : '3x4';
    const copiesPerPlant = Math.min(
      Math.max(Number(body?.copiesPerPlant) || 1, 1),
      120
    );

    if (plantIds.length === 0) {
      return NextResponse.json(
        { error: 'Seleccioná al menos una planta' },
        { status: 400 }
      );
    }

    const { data: nursery } = await supabase
      .from('nurseries')
      .select('id, name')
      .eq('owner_id', user.id)
      .single();

    if (!nursery) {
      return NextResponse.json({ error: 'Vivero no encontrado' }, { status: 404 });
    }

    const { data: plants, error } = await supabase
      .from('plants')
      .select('id, short_code, name, scientific_name')
      .eq('nursery_id', nursery.id)
      .in('id', plantIds);

    if (error || !plants || plants.length === 0) {
      return NextResponse.json(
        { error: 'No se encontraron plantas para imprimir' },
        { status: 404 }
      );
    }

    const perPage = layout === '4x6' ? 24 : layout === 'thermal_60x40' ? 1 : 12;
    let labels: LabelPlantInput[] = [];

    if (mode === 'fill_page') {
      // Completa la(s) hoja(s) A4 sin dejar espacios en blanco
      const pagesNeeded = Math.ceil(plants.length / perPage);
      const totalSlots = pagesNeeded * perPage;
      for (let i = 0; i < totalSlots; i++) {
        labels.push(plants[i % plants.length]);
      }
    } else if (mode === 'copies') {
      for (const plant of plants) {
        for (let c = 0; c < copiesPerPlant; c++) {
          labels.push(plant);
        }
      }
    } else {
      labels = plants;
    }

    const pdfBytes = await generateLabelsPdf(labels, nursery.name, layout);

    return new NextResponse(Buffer.from(pdfBytes), {
      status: 200,
      headers: {
        'Content-Type': 'application/pdf',
        'Content-Disposition': 'attachment; filename="greencode-etiquetas.pdf"',
      },
    });
  } catch {
    return NextResponse.json(
      { error: 'Error generando el PDF de etiquetas' },
      { status: 500 }
    );
  }
}
