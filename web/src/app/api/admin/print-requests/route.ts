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
    const requestId = typeof body?.requestId === 'string' ? body.requestId : '';
    const action = body?.action === 'reject' ? 'reject' : 'print';

    if (!requestId) {
      return NextResponse.json({ error: 'Falta requestId' }, { status: 400 });
    }

    if (action === 'reject') {
      const { error } = await supabase.rpc('admin_reject_print_request', {
        p_request_id: requestId,
      });

      if (error) {
        const status = error.message.toLowerCase().includes('unauthorized')
          ? 403
          : 500;
        return NextResponse.json({ error: error.message }, { status });
      }

      return NextResponse.json({ ok: true });
    }

    const { data, error } = await supabase.rpc('admin_prepare_print_request', {
      p_request_id: requestId,
    });

    if (error || !data) {
      const status = error?.message.toLowerCase().includes('unauthorized')
        ? 403
        : 500;
      return NextResponse.json(
        { error: error?.message || 'Error preparando solicitud de impresión' },
        { status }
      );
    }

    const prepared = data as {
      nursery_name: string;
      layout: LabelLayout;
      labels: LabelPlantInput[];
    };

    const pdfBytes = await generateLabelsPdf(
      prepared.labels,
      prepared.nursery_name,
      prepared.layout
    );

    const safeSlug = prepared.nursery_name
      .toLowerCase()
      .replace(/[^a-z0-9]+/g, '-')
      .replace(/^-|-$/g, '') || 'vivero';

    return new NextResponse(Buffer.from(pdfBytes), {
      status: 200,
      headers: {
        'Content-Type': 'application/pdf',
        'Content-Disposition': `attachment; filename="greencode-${safeSlug}-${prepared.layout}.pdf"`,
      },
    });
  } catch {
    return NextResponse.json(
      { error: 'Error procesando solicitud de impresión' },
      { status: 500 }
    );
  }
}
