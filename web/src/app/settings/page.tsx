import { Suspense } from 'react';
import { redirect } from 'next/navigation';
import { createClient } from '@/lib/supabase/server';
import { DashboardNav } from '@/components/dashboard/DashboardNav';
import { SettingsClient } from '@/components/settings/SettingsClient';
import type { Nursery } from '@/types/database';

async function SettingsContent() {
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

  const [{ count: plantCount }, { data: pendingReq }] = await Promise.all([
    supabase
      .from('plants')
      .select('id', { count: 'exact', head: true })
      .eq('nursery_id', nursery.id),
    supabase
      .from('plan_requests')
      .select('requested_plan, created_at')
      .eq('nursery_id', nursery.id)
      .eq('status', 'pending')
      .order('created_at', { ascending: false })
      .limit(1)
      .maybeSingle(),
  ]);

  return (
    <div className="min-h-screen w-full overflow-x-hidden bg-[#F5F5F5] text-[#333333]">
      <DashboardNav
        nurseryName={(nursery as Nursery).name}
        plan={(nursery as Nursery).plan}
      />

      <main className="w-full px-4 pb-24 pt-6 sm:px-6 sm:py-6 lg:px-8">
        <div className="mb-6">
          <h1 className="text-2xl font-bold tracking-tight text-neutral-900">
            Configuración del Vivero
          </h1>
          <p className="text-sm text-neutral-500">
            Personalizá tu marca y conectá el WhatsApp para recibir consultas.
          </p>
        </div>

        <SettingsClient
          nursery={nursery as Nursery}
          userEmail={user.email || ''}
          plantCount={plantCount || 0}
          pendingPlanRequest={pendingReq?.requested_plan || null}
        />
      </main>
    </div>
  );
}

export default function SettingsPage() {
  return (
    <Suspense fallback={<div className="min-h-screen bg-[#F5F5F5] p-8 text-sm text-neutral-500">Cargando configuración...</div>}>
      <SettingsContent />
    </Suspense>
  );
}
