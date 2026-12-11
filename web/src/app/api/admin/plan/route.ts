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
    const nurseryId = typeof body?.nurseryId === 'string' ? body.nurseryId : '';
    const plan =
      body?.plan === 'pro' || body?.plan === 'enterprise' || body?.plan === 'free'
        ? body.plan
        : null;
    const requestId =
      typeof body?.requestId === 'string' ? body.requestId : null;
    const requestStatus =
      body?.requestStatus === 'rejected' || body?.requestStatus === 'pending'
        ? body.requestStatus
        : 'approved';
    const extendDays =
      typeof body?.extendDays === 'number' && Number.isFinite(body.extendDays)
        ? Math.trunc(body.extendDays)
        : null;
    const expiresAt =
      typeof body?.expiresAt === 'string' && body.expiresAt.trim()
        ? body.expiresAt.trim()
        : null;

    if (!nurseryId || !plan) {
      return NextResponse.json({ error: 'Datos inválidos' }, { status: 400 });
    }

    const { data, error } = await supabase.rpc('admin_update_nursery_plan', {
      p_nursery_id: nurseryId,
      p_plan: plan,
      p_request_id: requestId,
      p_request_status: requestStatus,
      p_extend_days: extendDays,
      p_expires_at: expiresAt,
    });

    if (error) {
      const status = error.message.toLowerCase().includes('unauthorized')
        ? 403
        : 500;
      return NextResponse.json({ error: error.message }, { status });
    }

    return NextResponse.json({
      ok: true,
      plan_expires_at: (data as { plan_expires_at?: string | null } | null)?.plan_expires_at ?? null,
    });
  } catch {
    return NextResponse.json(
      { error: 'Error procesando solicitud de manager' },
      { status: 500 }
    );
  }
}
