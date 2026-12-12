import { Suspense } from 'react';
import { redirect } from 'next/navigation';
import Link from 'next/link';
import { createClient } from '@/lib/supabase/server';
import { DashboardNav } from '@/components/dashboard/DashboardNav';
import { ProperNameSamplesButton } from '@/components/analytics/ProperNameSamplesButton';
import type { Nursery, PlantAnalytics, PlantInstance } from '@/types/database';

async function AnalyticsContent() {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  if (!user) redirect('/login');

  const { data: nursery } = await supabase
    .from('nurseries')
    .select('*')
    .eq('owner_id', user.id)
    .maybeSingle();

  if (!nursery) redirect('/dashboard');

  const [{ data: analyticsData }, { data: instancesData }, { data: plantsData }] =
    await Promise.all([
      supabase
        .from('plant_analytics')
        .select('*')
        .eq('nursery_id', nursery.id),
      supabase
        .from('plant_instances')
        .select(
          'id, nursery_id, plant_id, qr_token, assigned_name_id, display_name, name_prefix, name_story, status, created_at, activated_at, plant_names(name)'
        )
        .eq('nursery_id', nursery.id)
        .neq('status', 'void')
        .order('created_at', { ascending: false }),
      supabase
        .from('plants')
        .select('id, name, scientific_name, short_code, qr_active')
        .eq('nursery_id', nursery.id),
    ]);

  const rows = ((analyticsData || []) as PlantAnalytics[]).sort(
    (a, b) => Number(b.total_scans || 0) - Number(a.total_scans || 0)
  );

  const totalSpecies = (plantsData || []).length;
  const activeQrs = (plantsData || []).filter((p) => p.qr_active).length;
  const totalScans = rows.reduce((s, r) => s + Number(r.total_scans || 0), 0);
  const totalWa = rows.reduce(
    (s, r) => s + Number(r.total_whatsapp_clicks || 0),
    0
  );
  const conversion =
    totalScans > 0 ? Math.round((totalWa / totalScans) * 100) : 0;
  const maxScans = Math.max(...rows.map((r) => Number(r.total_scans || 0)), 1);

  return (
    <div className="min-h-screen w-full overflow-x-hidden bg-[#F5F5F5] text-[#333333]">
      <DashboardNav
        nurseryName={(nursery as Nursery).name}
        plan={(nursery as Nursery).plan}
      />

      <main className="w-full px-4 pb-24 pt-6 sm:px-6 sm:py-6 lg:px-8">
        <div className="mb-6 flex flex-col justify-between gap-4 sm:flex-row sm:items-center">
          <div>
            <h1 className="text-2xl font-bold tracking-tight text-neutral-900">
              Estadísticas de Escaneos
            </h1>
            <p className="text-sm text-neutral-500">
              Medí qué especies generan mayor interés y cuántas consultas llegan a
              tu WhatsApp.
            </p>
          </div>
          {(nursery as Nursery).proper_names_enabled && (
            <ProperNameSamplesButton
              nurseryId={(nursery as Nursery).id}
              nurseryName={(nursery as Nursery).name}
              initialInstances={(instancesData || []) as unknown as PlantInstance[]}
              plants={plantsData || []}
            />
          )}
        </div>

        <div className="mb-6 grid grid-cols-2 gap-4 sm:grid-cols-3 lg:grid-cols-5">
          <div className="rounded-2xl border border-neutral-200 bg-white p-5 shadow-sm">
            <div className="text-xs font-medium text-neutral-500">Especies</div>
            <div className="mt-1 text-3xl font-bold text-neutral-900">
              {totalSpecies}
            </div>
          </div>
          <div className="rounded-2xl border border-neutral-200 bg-white p-5 shadow-sm">
            <div className="text-xs font-medium text-neutral-500">QR Activos</div>
            <div className="mt-1 text-3xl font-bold text-neutral-900">
              {activeQrs}
            </div>
          </div>
          <div className="rounded-2xl border border-neutral-200 bg-white p-5 shadow-sm">
            <div className="text-xs font-medium text-neutral-500">
              Escaneos
            </div>
            <div className="mt-1 text-3xl font-bold text-[#2E7D32]">
              {totalScans}
            </div>
          </div>
          <div className="rounded-2xl border border-neutral-200 bg-white p-5 shadow-sm">
            <div className="text-xs font-medium text-neutral-500">
              Clics WhatsApp
            </div>
            <div className="mt-1 text-3xl font-bold text-[#2E7D32]">
              {totalWa}
            </div>
          </div>
          <div className="col-span-2 rounded-2xl border border-neutral-200 bg-white p-5 shadow-sm sm:col-span-1">
            <div className="text-xs font-medium text-neutral-500">
              Tasa de Conversión
            </div>
            <div className="mt-1 text-3xl font-bold text-neutral-900">
              {conversion}%
            </div>
          </div>
        </div>

        {rows.length === 0 ? (
          <div className="rounded-3xl border border-dashed border-neutral-300 bg-white p-12 text-center">
            <p className="font-semibold text-neutral-800">
              Aún no hay plantas registradas para medir
            </p>
            <Link
              href="/dashboard"
              className="mt-3 inline-block rounded-xl bg-[#2E7D32] px-4 py-2 text-xs font-semibold text-white"
            >
              Ir al Panel
            </Link>
          </div>
        ) : (
          <div className="grid gap-6 lg:grid-cols-5">
            <div className="rounded-3xl border border-neutral-200 bg-white p-6 shadow-sm lg:col-span-3">
              <h2 className="text-base font-bold text-neutral-900">
                Top plantas más vistas
              </h2>
              <p className="mb-5 text-xs text-neutral-500">
                Escaneos acumulados por ficha digital
              </p>

              <div className="space-y-4">
                {rows.slice(0, 8).map((r) => {
                  const scans = Number(r.total_scans || 0);
                  const pct = Math.round((scans / maxScans) * 100);
                  return (
                    <div
                      key={r.plant_id}
                      className="grid grid-cols-[130px_1fr_44px] items-center gap-3 sm:grid-cols-[170px_1fr_52px]"
                    >
                      <span className="truncate text-xs font-semibold text-neutral-800">
                        {r.name}
                      </span>
                      <div className="h-3.5 overflow-hidden rounded-full bg-neutral-100">
                        <div
                          className="h-full rounded-full bg-gradient-to-r from-[#2E7D32] to-[#4CAF50] transition-all"
                          style={{ width: `${pct}%` }}
                        />
                      </div>
                      <span className="text-right text-xs font-bold text-[#2E7D32]">
                        {scans}
                      </span>
                    </div>
                  );
                })}
              </div>
            </div>

            <div className="rounded-3xl border border-neutral-200 bg-white p-6 shadow-sm lg:col-span-2">
              <h2 className="text-base font-bold text-neutral-900">
                Ranking y WhatsApp
              </h2>
              <p className="mb-4 text-xs text-neutral-500">
                Clics directos desde la ficha
              </p>

              <div className="space-y-2.5">
                {rows.slice(0, 8).map((r, idx) => (
                  <Link
                    key={r.plant_id}
                    href={`/q/${r.short_code}`}
                    target="_blank"
                    className="flex items-center justify-between gap-3 rounded-xl bg-neutral-50 px-3.5 py-2.5 transition hover:bg-[#E8F5E9]/60"
                  >
                    <div className="flex min-w-0 items-center gap-2.5">
                      <span
                        className={`grid h-6 w-6 shrink-0 place-items-center rounded-full text-xs font-bold ${
                          idx === 0
                            ? 'bg-[#2E7D32] text-white'
                            : 'border border-neutral-200 bg-white text-neutral-700'
                        }`}
                      >
                        {idx + 1}
                      </span>
                      <span className="truncate text-xs font-semibold text-neutral-900">
                        {r.name}
                      </span>
                    </div>
                    <div className="shrink-0 text-right text-[11px] font-semibold text-neutral-500">
                      <span>{r.total_scans} vistas</span>
                      <span className="ml-2 text-[#2E7D32]">
                        · {r.total_whatsapp_clicks} WA
                      </span>
                    </div>
                  </Link>
                ))}
              </div>
            </div>
          </div>
        )}
      </main>
    </div>
  );
}

export default function AnalyticsPage() {
  return (
    <Suspense fallback={<div className="min-h-screen bg-[#F5F5F5] p-8 text-sm text-neutral-500">Cargando estadísticas...</div>}>
      <AnalyticsContent />
    </Suspense>
  );
}
