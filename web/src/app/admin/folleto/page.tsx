import { Suspense } from 'react';
import { redirect } from 'next/navigation';
import { createClient } from '@/lib/supabase/server';
import {
  FlyerA5Client,
  type FlyerPlantOption,
} from '@/components/admin/FlyerA5Client';

async function FlyerContent() {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  if (!user) {
    redirect('/login');
  }

  const { data: adminCheck, error: adminErr } = await supabase.rpc(
    'is_greencode_admin'
  );
  if (adminErr || !adminCheck) {
    redirect('/dashboard');
  }

  const { data: plantsData } = await supabase
    .from('plants')
    .select('id, name, scientific_name, short_code')
    .order('created_at', { ascending: false })
    .limit(50);

  const defaultBaseUrl =
    process.env.NEXT_PUBLIC_APP_URL &&
    !process.env.NEXT_PUBLIC_APP_URL.includes('localhost')
      ? process.env.NEXT_PUBLIC_APP_URL
      : 'https://greencode-peach.vercel.app';

  return (
    <FlyerA5Client
      plants={(plantsData || []) as FlyerPlantOption[]}
      defaultBaseUrl={defaultBaseUrl}
      defaultEmail={user.email || ''}
    />
  );
}

export default function AdminFlyerPage() {
  return (
    <Suspense
      fallback={
        <div className="min-h-screen bg-neutral-100 p-8 text-sm text-neutral-500">
          Cargando folleto A5...
        </div>
      }
    >
      <FlyerContent />
    </Suspense>
  );
}
