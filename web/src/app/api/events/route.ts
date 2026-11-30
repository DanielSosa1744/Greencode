import { NextResponse } from 'next/server';
import { createClient } from '@/lib/supabase/server';

export async function POST(req: Request) {
  try {
    const body = await req.json();
    const { plant_id, nursery_id, event_type } = body ?? {};

    if (!plant_id || !nursery_id) {
      return NextResponse.json({ error: 'Datos incompletos' }, { status: 400 });
    }

    const type = event_type === 'whatsapp_click' ? 'whatsapp_click' : 'scan';
    const supabase = await createClient();

    const { error } = await supabase.from('scan_events').insert({
      plant_id,
      nursery_id,
      event_type: type,
      user_agent: req.headers.get('user-agent') || null,
    });

    if (error) {
      return NextResponse.json({ error: error.message }, { status: 500 });
    }

    return NextResponse.json({ ok: true });
  } catch {
    return NextResponse.json({ error: 'Error procesando evento' }, { status: 400 });
  }
}
