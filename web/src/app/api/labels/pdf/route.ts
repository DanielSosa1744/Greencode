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
    const reprintInstanceToken =
      typeof body?.reprintInstanceToken === 'string'
        ? body.reprintInstanceToken.trim()
        : '';
    const mode: 'once' | 'fill_page' | 'copies' =
      body?.mode === 'fill_page' || body?.mode === 'copies' ? body.mode : 'once';
    const layout: LabelLayout =
      body?.layout === '4x6'
        ? '4x6'
        : body?.layout === '30x40'
        ? '30x40'
        : body?.layout === 'thermal_60x40'
        ? 'thermal_60x40'
        : '3x4';
    const copiesPerPlant = Math.min(
      Math.max(Number(body?.copiesPerPlant) || 1, 1),
      120
    );

    if (!reprintInstanceToken && plantIds.length === 0) {
      return NextResponse.json(
        { error: 'Seleccioná al menos una planta' },
        { status: 400 }
      );
    }

    const { data: nursery } = await supabase
      .from('nurseries')
      .select('id, name, proper_names_enabled')
      .eq('owner_id', user.id)
      .single();

    if (!nursery) {
      return NextResponse.json({ error: 'Vivero no encontrado' }, { status: 404 });
    }

    if (reprintInstanceToken) {
      const { data: instance, error: instErr } = await supabase
        .from('plant_instances')
        .select('id, plant_id, qr_token')
        .eq('nursery_id', nursery.id)
        .eq('qr_token', reprintInstanceToken)
        .neq('status', 'void')
        .single();

      if (instErr || !instance) {
        return NextResponse.json(
          { error: 'Etiqueta QR no encontrada' },
          { status: 404 }
        );
      }

      const { data: plant, error: plantErr } = await supabase
        .from('plants')
        .select('id, short_code, name, scientific_name')
        .eq('nursery_id', nursery.id)
        .eq('id', instance.plant_id)
        .single();

      if (plantErr || !plant) {
        return NextResponse.json(
          { error: 'Planta asociada no encontrada' },
          { status: 404 }
        );
      }

      const reprintCount = mode === 'copies' ? copiesPerPlant : 1;
      const reprintLabels: LabelPlantInput[] = Array.from(
        { length: reprintCount },
        () => ({
          ...plant,
          qr_token: instance.qr_token,
        })
      );

      const pdfBytes = await generateLabelsPdf(
        reprintLabels,
        nursery.name,
        layout
      );

      return new NextResponse(Buffer.from(pdfBytes), {
        status: 200,
        headers: {
          'Content-Type': 'application/pdf',
          'Content-Disposition': `attachment; filename="greencode-reimpresion-${instance.qr_token}.pdf"`,
        },
      });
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

    const perPage =
      layout === '30x40'
        ? 36
        : layout === '4x6'
        ? 24
        : layout === 'thermal_60x40'
        ? 1
        : 12;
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

    if (nursery.proper_names_enabled && labels.length > 0) {
      const instancesToInsert = labels.map((plant) => ({
        nursery_id: nursery.id,
        plant_id: plant.id,
        qr_token: crypto.randomUUID().replace(/-/g, '').slice(0, 8),
        status: 'pending' as const,
      }));

      const { error: insertErr } = await supabase
        .from('plant_instances')
        .insert(instancesToInsert);

      if (insertErr) {
        return NextResponse.json(
          { error: 'Error creando códigos QR únicos para las etiquetas' },
          { status: 500 }
        );
      }

      labels = labels.map((plant, idx) => ({
        ...plant,
        qr_token: instancesToInsert[idx].qr_token,
      }));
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
