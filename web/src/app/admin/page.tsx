import { Suspense } from 'react';
import { redirect } from 'next/navigation';
import { createClient } from '@/lib/supabase/server';
import { AdminClient, type AdminOverviewData } from '@/components/admin/AdminClient';

async function AdminContent() {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  if (!user) {
    redirect('/login');
  }

  const { data, error } = await supabase.rpc('admin_get_overview');

  if (error || !data) {
    redirect('/dashboard');
  }

  return (
    <AdminClient
      initialData={data as AdminOverviewData}
      adminEmail={user.email || ''}
    />
  );
}

export default function AdminPage() {
  return (
    <Suspense
      fallback={
        <div className="min-h-screen bg-[#F5F5F5] p-8 text-sm text-neutral-500">
          Cargando panel de manager...
        </div>
      }
    >
      <AdminContent />
    </Suspense>
  );
}
